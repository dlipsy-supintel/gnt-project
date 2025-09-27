from dbfread import DBF, FieldParser
import os
import argparse
import pandas as pd

class CustomFieldParser(FieldParser):
    def parseC(self, field, data):
        try:
            return data.decode('utf-8')
        except UnicodeDecodeError:
            return data.decode('utf-8', errors='replace')

def map_field_type(field):
    field_type = field.type
    length = field.length
    decimal_count = field.decimal_count

    if field.name == 'Utf8m':  # Handle the Utf8m field as TEXT
        return "NVARCHAR(MAX)"

    if field_type == 'C':  # Character
        if length > 0:
            return f"NVARCHAR({length})"
        else:
            return "NVARCHAR(MAX)"
    elif field_type == 'N':  # Numeric
        if decimal_count == 0:
            if length <= 9:
                return "INT"
            elif length <= 18:
                return "BIGINT"
            else:
                return "DECIMAL"
        else:
            return f"DECIMAL({length},{decimal_count})"
    elif field_type == 'F':  # Float
        return "FLOAT"
    elif field_type == 'D':  # Date
        return "DATE"
    elif field_type == 'T':  # Timestamp
        return "DATETIME"
    elif field_type == 'L':  # Logical
        return "BIT"
    elif field_type == 'M':  # Memo
        return "NVARCHAR(MAX)"
    elif field_type in ('B', 'G', 'P'):  # Binary, General, Picture
        return "VARBINARY(MAX)"
    else:
        return "NVARCHAR(MAX)"  # Default type

def generate_create_table_sql(dbf_table, table_name):
    field_names_set = set()
    fields_sql = []

    for field in dbf_table.fields:
        field_name = field.name.strip()
        field_name = field_name.replace(' ', '_')
        
        # Handle duplicate field names
        original_field_name = field_name
        counter = 1
        while field_name in field_names_set:
            field_name = f"{original_field_name}_{counter}"
            counter += 1
            
        field_names_set.add(field_name)
        sql_type = map_field_type(field)
        fields_sql.append(f'[{field_name}] {sql_type}')
    
    fields_sql_str = ',\n '.join(fields_sql)
    create_table_sql = f"""
IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = '{table_name.lower()}')
BEGIN
    CREATE TABLE [{table_name.lower()}] (
     {fields_sql_str}
    );
END
GO
"""
    return create_table_sql

def main():
    parser = argparse.ArgumentParser(description='Generate SQL Server table creation script from DBF files')
    parser.add_argument('dbf_folder', help='Folder path containing DBF files')
    parser.add_argument('--output', default='create_tables.sql', help='Output SQL file (default: create_tables.sql)')
    args = parser.parse_args()

    if not os.path.exists(args.dbf_folder):
        print(f"Error: Directory {args.dbf_folder} does not exist.")
        return 1

    dbf_files = [f for f in os.listdir(args.dbf_folder) if f.lower().endswith('.dbf')]
    
    sql_lines = [
        '-- SQL Server table creation script generated from DBF files',
        'SET NOCOUNT ON;',
        'GO\n'
    ]

    for dbf_file in dbf_files:
        full_path = os.path.join(args.dbf_folder, dbf_file)
        table_name = os.path.splitext(dbf_file)[0]
        
        try:
            dbf_table = DBF(full_path, encoding='utf-8', char_decode_errors='replace',
                          parserclass=CustomFieldParser, ignore_missing_memofile=True)
            
            create_table_sql = generate_create_table_sql(dbf_table, table_name)
            sql_lines.append(f'-- Creating table for {dbf_file}')
            sql_lines.append(create_table_sql)
            sql_lines.append('')
            
        except Exception as e:
            print(f"Error processing {dbf_file}: {e}")
            continue

    with open(args.output, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_lines))
    print(f"SQL table creation script written to {args.output}")

if __name__ == '__main__':
    main() 