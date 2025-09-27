from dbfread import DBF, FieldParser
import pyodbc
import os
import json
import argparse
import traceback
from tqdm import tqdm
import time
import pandas as pd
from collections import defaultdict
import sys
import itertools
import tempfile
import gc
import psutil

# Constants
SKIP_FILE_PATH = "Skip_files.json"
ERROR_LOG_PATH = "errors.log"
DB_CONFIG_FILE = "db_config_server.json"

def ensure_output_directory(base_dir='dbf_folder'):
    """Create the output directory if it doesn't exist."""
    if not os.path.exists(base_dir):
        os.makedirs(base_dir, exist_ok=True)
    return base_dir

def check_memory_usage(max_memory_mb=4096):
    """Monitor and manage memory usage"""
    process = psutil.Process(os.getpid())
    memory_mb = process.memory_info().rss / 1024 / 1024
    if memory_mb > max_memory_mb * 0.9:
        print(f"Memory usage high: {memory_mb:.1f}MB/{max_memory_mb}MB. Freeing resources...")
        gc.collect()
    return memory_mb

class CustomFieldParser(FieldParser):
    """Handle special encoding and null characters"""
    def parseC(self, field, data):
        try:
            return data.decode('utf-8', errors='replace').replace('\x00', '')
        except UnicodeDecodeError:
            return data.decode('latin-1', errors='replace').replace('\x00', '')

def sanitize_value(value):
    """Clean data for SQL insertion with proper quote handling"""
    if value is None:
        return "NULL"
    elif isinstance(value, str):
        # Remove NUL characters and escape single quotes - do this outside f-string
        clean_value = value.replace(chr(0), '')
        escaped_value = clean_value.replace("'", "''")
        return f"N'{escaped_value}'"
    elif isinstance(value, bytes):
        try:
            # Handle bytes by decoding and then sanitizing
            text = value.decode('utf-8', errors='replace')
            clean_text = text.replace(chr(0), '')
            escaped_text = clean_text.replace("'", "''")
            return f"N'{escaped_text}'"
        except:
            # If decoding fails, convert to hex representation
            return f"0x{value.hex()}"
    elif isinstance(value, bool):
        return "1" if value else "0"
    elif isinstance(value, (int, float)):
        return str(value)
    else:
        # For any other types, convert to string and sanitize
        str_value = str(value)
        clean_value = str_value.replace(chr(0), '')
        escaped_value = clean_value.replace("'", "''")
        return f"N'{escaped_value}'"

def map_field_type(field):
    field_type = field.type
    length = field.length
    decimal_count = field.decimal_count
    
    if field.name == 'Utf8m': # Handle the Utf8m field as TEXT
        return "NVARCHAR(MAX)"
    
    if field_type == 'C': # Character
        return "NVARCHAR(MAX)"
    elif field_type == 'N': # Numeric
        if decimal_count == 0:
            if length <= 9:
                return "INT"
            elif length <= 18:
                return "BIGINT"
            else:
                return "DECIMAL"
        else:
            return f"DECIMAL({length},{decimal_count})"
    elif field_type == 'F': # Float
        return "FLOAT"
    elif field_type == 'D': # Date
        return "DATE"
    elif field_type == 'T': # Timestamp
        return "DATETIME"
    elif field_type == 'L': # Logical
        return "BIT"
    elif field_type == 'M': # Memo
        return "NVARCHAR(MAX)"
    elif field_type in ('B', 'G', 'P'): # Binary, General, Picture
        return "VARBINARY(MAX)"
    else:
        return "NVARCHAR(MAX)" # Default type

def generate_create_table_sql(dbf_table, table_name):
    """Generate SQL with proper schema handling"""
    fields = []
    seen = set()
    for field in dbf_table.fields:
        name = field.name.strip().lower().replace(' ', '_')
        original = name
        counter = 1
        while name in seen:
            name = f"{original}_{counter}"
            counter += 1
        seen.add(name)
        
        sql_type = map_field_type(field)
        fields.append(f'[{name}] {sql_type}')
    
    return f"CREATE TABLE [{table_name}] (\n    " + ",\n    ".join(fields) + "\n);"

def process_dbf_in_chunks(dbf_path, output_dir, table_name, batch_size=100000):
    """Process large DBF files in memory-efficient chunks"""
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
              parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    # Get field names and build columns string
    columns = [field.name.strip().lower().replace(' ', '_') for field in dbf.fields]
    columns_str = ', '.join(f'[{col}]' for col in columns)
    
    # Process in batches
    file_counter = 1
    record_count = 0
    batch_records = []
    
    print(f"Processing {table_name}: {len(dbf)} records")
    
    for record in tqdm(dbf, desc=f"Processing {table_name}", unit="records"):
        # Add record to batch
        batch_records.append(record)
        record_count += 1
        
        # When batch is full, write to file and clear batch
        if len(batch_records) >= batch_size:
            write_sql_batch(batch_records, output_dir, table_name, file_counter, columns, columns_str)
            file_counter += 1
            batch_records = []  # Clear batch
            gc.collect()  # Free memory
    
    # Write any remaining records
    if batch_records:
        write_sql_batch(batch_records, output_dir, table_name, file_counter, columns, columns_str)
    
    print(f"Created {file_counter} SQL files for {table_name} ({record_count} records total)")

def write_sql_batch(batch_records, output_dir, table_name, file_counter, columns, columns_str):
    """Write batch to SQL file"""
    output_file = os.path.join(output_dir, f"{table_name}_{file_counter}.sql")
    
    with open(output_file, 'w', encoding='utf-8') as f:
        f.write(f"-- INSERT script for {table_name} (batch {file_counter})\n")
        f.write(f"-- Records: {len(batch_records)}\n\n")
        
        for record in batch_records:
            values = []
            for col in columns:
                val = record.get(col)
                values.append(sanitize_value(val))
            
            values_str = ', '.join(values)
            f.write(f"INSERT INTO [{table_name}] ({columns_str}) VALUES ({values_str});\n")
    
    print(f"  Created {output_file} with {len(batch_records)} records")

def detect_unique_keys(dbf_path, chunk_size=100000, sample_size=None, max_memory_mb=4096):
    """Identify columns with unique values in a DBF file using memory-efficient chunking."""
    print(f"Analyzing unique keys in {dbf_path}...")
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
             parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    # Get total records and column names first
    total_records = len(dbf)
    if total_records == 0:
        return []
    
    # For extremely large files, use sampling
    if sample_size and total_records > sample_size:
        print(f"Large file detected ({total_records} rows). Using sampling approach...")
        return detect_unique_keys_sampling(dbf_path, sample_size, max_memory_mb)
    
    # Process in chunks to avoid memory issues
    print(f"Processing {total_records} records in chunks of {chunk_size}...")
    
    # Initialize tracking for unique values
    field_names = [field.name for field in dbf.fields]
    unique_value_counts = {field: set() for field in field_names}
    potential_unique_fields = set(field_names)
    
    # Process the file in chunks
    processed = 0
    for i in range(0, total_records, chunk_size):
        check_memory_usage(max_memory_mb)
        
        if not potential_unique_fields:
            print("No potential unique fields remaining. Stopping early.")
            break
        
        # Only process a chunk of records
        chunk_end = min(i + chunk_size, total_records)
        chunk_records = list(itertools.islice(dbf, i, chunk_end))
        chunk_df = pd.DataFrame(chunk_records)
        
        # Update potential unique fields
        for field in list(potential_unique_fields):
            if field not in chunk_df.columns:
                potential_unique_fields.remove(field)
                continue
            
            # Check if this column still has only unique values
            column_values = chunk_df[field].dropna()
            if len(column_values) != len(column_values.unique()):
                # Found duplicates, remove from candidates
                potential_unique_fields.remove(field)
            else:
                # Still potentially unique, update our uniqueness tracking
                unique_value_counts[field].update(column_values)
                
                # If we've seen duplicates across chunks, remove from candidates
                if len(unique_value_counts[field]) < processed + len(column_values):
                    potential_unique_fields.remove(field)
        
        processed += len(chunk_df)
        print(f"Processed {processed}/{total_records} records. {len(potential_unique_fields)} potential unique columns remaining.")
        
        # Release memory
        del chunk_records
        del chunk_df
        gc.collect()
    
    # Verify final candidates
    unique_columns = []
    for field in potential_unique_fields:
        if len(unique_value_counts[field]) == total_records:
            unique_columns.append(field)
    
    return unique_columns

def detect_unique_keys_sampling(dbf_path, sample_size=100000, max_memory_mb=4096):
    """Use statistical sampling to estimate unique keys in very large files."""
    print(f"Using sampling approach with {sample_size} records...")
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
             parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    total_records = len(dbf)
    
    # Take samples from beginning, middle and end of file
    samples = []
    sample_points = [0, total_records//2, max(0, total_records-sample_size//3)]
    sample_size_per_point = sample_size // 3
    
    for start_point in sample_points:
        check_memory_usage(max_memory_mb)
        end_point = min(start_point + sample_size_per_point, total_records)
        sample_chunk = list(itertools.islice(dbf, start_point, end_point))
        samples.extend(sample_chunk)
        print(f"Collected {len(samples)} sample records so far...")
    
    # Create DataFrame from samples
    df = pd.DataFrame(samples)
    
    # Find columns with unique values in the sample
    unique_candidates = []
    for column in df.columns:
        if df[column].nunique() == len(df) and df[column].notna().all():
            unique_candidates.append(column)
    
    # Free memory
    del samples
    del df
    gc.collect()
    
    print(f"Found {len(unique_candidates)} potential unique columns from sampling.")
    return unique_candidates

def analyze_keys(dbf_path, max_sample=500000, skip_large=False, max_memory_mb=4096, skip_keys=False):
    """Choose appropriate method based on file size"""
    if skip_keys:
        print(f"Skipping key analysis for {os.path.basename(dbf_path)} (--skip-keys enabled)")
        return []
        
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
             parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    record_count = len(dbf)
    file_name = os.path.basename(dbf_path)
    print(f"Analyzing {file_name}: {record_count} records")
    
    if record_count > 1000000 and skip_large:
        print(f"Skipping large file {file_name} (--skip-large-tables enabled)")
        return []
    
    if record_count > 5000000: # 5 million+
        print(f"Using optimized sampling for large file {file_name}")
        return detect_unique_keys_sampling(dbf_path, max_sample=max_sample, max_memory_mb=max_memory_mb)
    elif record_count > 1000000: # 1 million+
        print(f"Using chunked approach for medium file {file_name}")
        return detect_unique_keys(dbf_path, chunk_size=100000, sample_size=min(500000, max_sample), max_memory_mb=max_memory_mb)
    else:
        return detect_unique_keys(dbf_path, max_memory_mb=max_memory_mb)

def main():
    parser = argparse.ArgumentParser(description='DBF to SQL Server Migration Tool')
    parser.add_argument('dbf_folder', help='Folder containing DBF files')
    parser.add_argument('--schema-only', action='store_true', help='Only generate table creation scripts')
    parser.add_argument('--constraints-only', action='store_true', help='Only generate constraint scripts')
    parser.add_argument('--data-only', action='store_true', help='Only generate data insert scripts')
    parser.add_argument('--complete', action='store_true', help='Generate all scripts (schema, constraints, data)')
    parser.add_argument('--batch-size', type=int, default=100000, help='Records per insert file')
    parser.add_argument('--max-memory', type=int, default=4096, help='Maximum memory usage in MB')
    parser.add_argument('--max-retries', type=int, default=3, help='Max database operation retries')
    parser.add_argument('--output', default='dbf_folder', help='Output directory')
    parser.add_argument('--analyze-keys', action='store_true', help='Analyze and generate key constraints')
    parser.add_argument('--skip-large-tables', action='store_true', help='Skip constraint analysis for tables over 1M rows')
    parser.add_argument('--skip-keys', action='store_true', help='Skip all key analysis')
    
    args = parser.parse_args()
    output_dir = ensure_output_directory(args.output)
    
    print(f"Starting SQL script generation from {args.dbf_folder}")
    print(f"Output will be written to {args.output}")
    print(f"Using batch size of {args.batch_size} rows per file")
    
    # Get list of DBF files
    dbf_files = [f for f in os.listdir(args.dbf_folder) if f.lower().endswith('.dbf')]
    print(f"Found {len(dbf_files)} DBF files to process")
    
    # Create table schemas if needed
    if args.schema_only or args.complete or not (args.constraints_only or args.data_only):
        table_creation_script = os.path.join(output_dir, "01_create_tables.sql")
        with open(table_creation_script, 'w') as f:
            f.write("-- SQL Server table creation script\n\n")
            for dbf_file in dbf_files:
                full_path = os.path.join(args.dbf_folder, dbf_file)
                table_name = os.path.splitext(dbf_file)[0].lower()
                print(f"Generating creation script for {table_name}...")
                dbf_table = DBF(full_path, encoding='utf-8', char_decode_errors='replace',
                               parserclass=CustomFieldParser, ignore_missing_memofile=True)
                create_table_sql = generate_create_table_sql(dbf_table, table_name)
                f.write(f"IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = '{table_name}')\nBEGIN\n")
                f.write(create_table_sql)
                f.write("END\nGO\n\n")
                
                # Free memory after each table
                del dbf_table
                gc.collect()
        print(f"Table creation script generated: {table_creation_script}")
    
    # Generate data insert scripts if needed
    if args.data_only or args.complete or not (args.schema_only or args.constraints_only):
        for dbf_file in dbf_files:
            full_path = os.path.join(args.dbf_folder, dbf_file)
            table_name = os.path.splitext(dbf_file)[0].lower()
            try:
                process_dbf_in_chunks(full_path, output_dir, table_name, args.batch_size)
            except Exception as e:
                print(f"Error processing {dbf_file}: {e}")
                traceback.print_exc()
                continue
            
            # Clear memory between files
            gc.collect()
            check_memory_usage(args.max_memory)
    
    print("Operation completed successfully.")

if __name__ == "__main__":
    sys.exit(main())
