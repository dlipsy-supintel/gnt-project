from dbfread import DBF, FieldParser
import os
import argparse
import pandas as pd
from tqdm import tqdm

class CustomFieldParser(FieldParser):
    def parseC(self, field, data):
        try:
            return data.decode('utf-8')
        except UnicodeDecodeError:
            return data.decode('utf-8', errors='replace')

def sanitize_value(value):
    if value is None:
        return 'NULL'
    elif isinstance(value, str):
        # Escape single quotes and remove NUL characters
        return f"N'{value.replace('\'', '\'\'').replace('\x00', '')}'"
    elif isinstance(value, (int, float)):
        return str(value)
    elif isinstance(value, bool):
        return '1' if value else '0'
    else:
        return f"N'{str(value)}'"

def generate_inserts_for_table(dbf_path, table_name, max_file_size_mb=20, start_file_num=1):
    """Generate INSERT statements for a table, splitting into multiple files if needed."""
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
              parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    # Get field names and handle duplicates
    field_names_set = set()
    field_mappings = []
    
    for field in dbf.fields:
        original_field_name = field.name.strip()
        field_name = original_field_name.replace(' ', '_')
        
        counter = 1
        while field_name in field_names_set:
            field_name = f"{field_name}_{counter}"
            counter += 1
            
        field_names_set.add(field_name)
        field_mappings.append((original_field_name, field_name))
    
    # Prepare the INSERT statement template
    columns = ', '.join([f'[{adjusted_field_name}]' for _, adjusted_field_name in field_mappings])
    insert_template = f"INSERT INTO [{table_name.lower()}] ({columns}) VALUES "
    
    # Process records and write to files
    current_file = start_file_num
    current_size = 0
    current_file_lines = []
    max_size_bytes = max_file_size_mb * 1024 * 1024  # Convert MB to bytes
    
    total_records = len(dbf)
    print(f"\nProcessing {table_name} ({total_records} records)...")
    
    with tqdm(total=total_records, desc=f"Generating INSERTs for {table_name}") as pbar:
        for record in dbf:
            # Prepare values for this record
            values = []
            for original_field_name, _ in field_mappings:
                value = record.get(original_field_name)
                values.append(sanitize_value(value))
            
            # Create the INSERT statement
            insert_stmt = f"{insert_template}({', '.join(values)});\n"
            
            # Check if adding this statement would exceed the file size limit
            if current_size + len(insert_stmt.encode('utf-8')) > max_size_bytes and current_file_lines:
                # Write current file
                output_file = f"my_tables_data{current_file}.sql"
                with open(output_file, 'w', encoding='utf-8') as f:
                    f.write('\n'.join(current_file_lines))
                print(f"Created {output_file} ({current_size/1024/1024:.1f} MB)")
                
                # Reset for next file
                current_file += 1
                current_size = 0
                current_file_lines = []
            
            current_file_lines.append(insert_stmt)
            current_size += len(insert_stmt.encode('utf-8'))
            pbar.update(1)
    
    # Write any remaining statements
    if current_file_lines:
        output_file = f"my_tables_data{current_file}.sql"
        with open(output_file, 'w', encoding='utf-8') as f:
            f.write('\n'.join(current_file_lines))
        print(f"Created {output_file} ({current_size/1024/1024:.1f} MB)")
    
    return current_file + 1  # Return the next file number to use

def main():
    parser = argparse.ArgumentParser(description='Generate SQL INSERT statements from DBF files')
    parser.add_argument('dbf_folder', help='Folder path containing DBF files')
    parser.add_argument('--max-size', type=int, default=20, help='Maximum file size in MB (default: 20)')
    args = parser.parse_args()

    if not os.path.exists(args.dbf_folder):
        print(f"Error: Directory {args.dbf_folder} does not exist.")
        return 1

    dbf_files = sorted([f for f in os.listdir(args.dbf_folder) if f.lower().endswith('.dbf')])
    print(f"Found {len(dbf_files)} DBF files to process")
    
    # Add header to first file
    first_file = "my_tables_data1.sql"
    with open(first_file, 'w', encoding='utf-8') as f:
        f.write("-- SQL Server INSERT statements generated from DBF files\n")
        f.write("SET NOCOUNT ON;\nGO\n\n")
    
    current_file = 1
    
    for dbf_file in dbf_files:
        full_path = os.path.join(args.dbf_folder, dbf_file)
        table_name = os.path.splitext(dbf_file)[0]
        
        try:
            current_file = generate_inserts_for_table(full_path, table_name, args.max_size, current_file)
        except Exception as e:
            print(f"Error processing {dbf_file}: {e}")
            continue

    print("\nSQL INSERT statement generation complete.")
    print(f"Processed {len(dbf_files)} DBF files")

if __name__ == '__main__':
    main() 