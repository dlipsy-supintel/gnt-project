from dbfread import DBF, FieldParser
import pyodbc
import os
import json
import argparse
import traceback
from tqdm import tqdm # Progress bar library
import time
import pandas as pd

# Constants
SKIP_FILE_PATH = "Skip_files.json"
ERROR_LOG_PATH = "errors.log"

def load_skip_list():
    """Load the list of already processed files from JSON."""
    if os.path.exists(SKIP_FILE_PATH):
        with open(SKIP_FILE_PATH, 'r') as f:
            return set(json.load(f))
    return set()

def load_skip_config(config_file_path):
    """Load files marked as SKIP from a configuration CSV file, handling case and whitespace issues."""
    skip_files = set()
    try:
        config_df = pd.read_csv(config_file_path)
        if 'File' not in config_df.columns or 'Status' not in config_df.columns:
            print(f"Error: The configuration file {config_file_path} must contain 'File' and 'Status' columns.")
            return skip_files
        # Convert 'Status' to uppercase, strip whitespace, and filter files marked as 'SKIP'
        skip_files = set(config_df[config_df['Status'].str.upper().str.strip() == 'SKIP']['File'].str.strip())
        print(f"Loaded {len(skip_files)} files marked as 'SKIP' from configuration.")
    except Exception as e:
        print(f"Error loading skip configuration from {config_file_path}: {e}")
    return skip_files

def drop_skipped_tables(db_config, skip_files):
    """Drop tables in the database for files marked as SKIP."""
    try:
        conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        for skip_file in skip_files:
            table_name = os.path.splitext(skip_file)[0]
            cursor.execute(f"IF OBJECT_ID('{table_name}', 'U') IS NOT NULL DROP TABLE [{table_name}]")
            print(f"Dropped table '{table_name}' as it is marked 'SKIP'.")
        conn.commit()
        cursor.close()
        conn.close()
    except pyodbc.Error as err:
        print(f"Error dropping tables for skipped files: {err}")

def update_skip_list(skip_list):
    """Update the skip list JSON file with newly processed files."""
    with open(SKIP_FILE_PATH, 'w') as f:
        json.dump(list(skip_list), f)

def log_error(file_name, error_details):
    """Log the error details to the error log file."""
    with open(ERROR_LOG_PATH, 'a') as log_file:
        log_file.write(f"Error processing file: {file_name}\n")
        log_file.write(f"{error_details}\n\n")

def map_field_type(field):
    field_type = field.type
    length = field.length
    decimal_count = field.decimal_count

    if field.name == 'Utf8m': # Handle the Utf8m field as TEXT
        return "NVARCHAR(MAX)"

    if field_type == 'C': # Character
        if length > 0:
            return f"NVARCHAR({length})"
        else:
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

class CustomFieldParser(FieldParser):
    def parseC(self, field, data):
        if field.name == 'Utf8m': # Decode Utf8m field using UTF-8
            try:
                return data.decode('utf-8')
            except UnicodeDecodeError:
                return data.decode('utf-8', errors='replace')
        else:
            try:
                return data.decode('utf-8')
            except UnicodeDecodeError:
                return data.decode('utf-8', errors='replace')

def table_exists(db_config, table_name):
    try:
        conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        cursor.execute(f"SELECT 1 FROM INFORMATION_SCHEMA.TABLES WHERE TABLE_NAME = '{table_name}'")
        result = cursor.fetchone()
        cursor.close()
        conn.close()
        return result is not None
    except pyodbc.Error as err:
        print(f"Error checking if table exists: {err}")
        return False

def get_table_column_count(db_config, table_name):
    try:
        conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        cursor.execute(f"SELECT COUNT(*) FROM INFORMATION_SCHEMA.COLUMNS WHERE TABLE_NAME = '{table_name}'")
        column_count = cursor.fetchone()[0]
        cursor.close()
        conn.close()
        return column_count
    except pyodbc.Error as err:
        print(f"Error getting column count: {err}")
        return None

def get_table_row_count(db_config, table_name):
    try:
        conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        cursor.execute(f"SELECT COUNT(*) FROM [{table_name}]")
        row_count = cursor.fetchone()[0]
        cursor.close()
        conn.close()
        return row_count
    except pyodbc.Error as err:
        print(f"Error getting row count: {err}")
        return None

def create_table(db_config, create_table_sql, table_name):
    try:
        conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        cursor.execute(create_table_sql)
        conn.commit()
        cursor.close()
        conn.close()
        print("Table created successfully.")
    except pyodbc.Error as err:
        print(f"Error creating table: {err}")

def clear_table(db_config, table_name):
    try:
        conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
        conn = pyodbc.connect(conn_str)
        cursor = conn.cursor()
        cursor.execute(f"TRUNCATE TABLE [{table_name}]")
        conn.commit()
        cursor.close()
        conn.close()
        print("Table cleared successfully.")
    except pyodbc.Error as err:
        print(f"Error clearing table: {err}")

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
CREATE TABLE [{table_name}] (
 {fields_sql_str}
);
"""
    return create_table_sql

def sanitize_value(value):
    if isinstance(value, str):
        # Remove NUL characters
        return value.replace('\x00', '')
    return value

def insert_records(db_config, dbf_table, table_name, batch_size=500, max_retries=3):
    total_records = len(dbf_table)
    print(f"Total records to insert: {total_records}")
    
    field_names_set = set()
    field_mappings = []
    
    for field in dbf_table.fields:
        original_field_name = field.name.strip()
        field_name = original_field_name.replace(' ', '_')
        
        counter = 1
        while field_name in field_names_set:
            field_name = f"{field_name}_{counter}"
            counter += 1
            
        field_names_set.add(field_name)
        field_mappings.append((original_field_name, field_name))
    
    columns = ', '.join([f'[{adjusted_field_name}]' for _, adjusted_field_name in field_mappings])
    placeholders = ', '.join(['?'] * len(field_mappings))
    
    insert_sql = f"INSERT INTO [{table_name}] ({columns}) VALUES ({placeholders})"
    records_inserted = 0
    retries = 0
    
    records_list = list(dbf_table)
    
    with tqdm(total=total_records, desc=f"Inserting records into {table_name}", unit='record') as pbar:
        while records_inserted < total_records:
            try:
                conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={db_config['server']};DATABASE={db_config['database']};UID={db_config['username']};PWD={db_config['password']}"
                conn = pyodbc.connect(conn_str, timeout=max_retries * 10) # Set connection timeout
                cursor = conn.cursor()
                
                start_index = records_inserted
                end_index = min(records_inserted + batch_size, total_records)
                batch_records = records_list[start_index:end_index]
                
                data_to_insert = []
                for record in batch_records:
                    values = []
                    for original_field_name, adjusted_field_name in field_mappings:
                        value = record.get(original_field_name, None)
                        if isinstance(value, bytes):
                            value = value.decode('utf-8', errors='replace')
                        value = sanitize_value(value)
                        values.append(value)
                    data_to_insert.append(values)
                
                cursor.executemany(insert_sql, data_to_insert)
                conn.commit()
                
                records_inserted += len(data_to_insert)
                pbar.update(len(data_to_insert))
                
                cursor.close()
                conn.close()
                
                retries = 0 # Reset retries after a successful batch
                
            except pyodbc.Error as err:
                error_message = f"SQL Server Error inserting records in {table_name}: {err}"
                log_error(table_name, error_message)
                print(f"An error occurred while inserting records into {table_name}. Check {ERROR_LOG_PATH} for details.")
                break # Skip to the next file
                
            except Exception as e:
                error_message = f"Unexpected Error in {table_name}: {traceback.format_exc()}"
                log_error(table_name, error_message)
                print(f"An unexpected error occurred while processing {table_name}. Check {ERROR_LOG_PATH} for details.")
                break # Skip to the next file
                
    if records_inserted == total_records:
        print(f"Data inserted successfully. Total records inserted: {records_inserted}")
    else:
        print(f"Data insertion incomplete. Records inserted: {records_inserted} out of {total_records}")

if __name__ == "__main__":
    # Set up command-line argument parsing
    parser = argparse.ArgumentParser(description='Convert DBF files to SQL Server tables.')
    parser.add_argument('dbf_folder', help='Path to the folder containing DBF files')
    parser.add_argument('--config', dest='config_path', default='db_config.json',
                        help='Path to the database configuration JSON file (default: db_config.json)')
    parser.add_argument('--batch-size', dest='batch_size', type=int, default=500,
                        help='Number of records to insert per batch (default: 500)')
    parser.add_argument('--max-retries', dest='max_retries', type=int, default=3,
                        help='Maximum number of retries on connection loss (default: 3)')
    parser.add_argument('--error-log', dest='error_log', default='errors.log',
                        help='Path to the error log file (default: errors.log)')
    parser.add_argument('--skip-config', dest='skip_config', default='skip_config.csv',
                        help='Path to the CSV file listing files to skip (default: skip_config.csv)')
                        
    args = parser.parse_args()
    
    dbf_folder = args.dbf_folder
    config_path = args.config_path
    batch_size = args.batch_size
    max_retries = args.max_retries
    ERROR_LOG_PATH = args.error_log # Set custom error log path if provided
    skip_config_path = args.skip_config # Set skip configuration file path
    
    # Load DB config from JSON file
    try:
        with open(config_path, 'r') as f:
            db_config = json.load(f)
            
        # Ensure required keys exist
        if not all(key in db_config for key in ['server', 'database', 'username', 'password']):
            print("Error: The database configuration file must contain 'server', 'database', 'username', and 'password' keys.")
            exit(1)
    except FileNotFoundError:
        print(f"Configuration file not found: {config_path}")
        exit(1)
    except json.JSONDecodeError as e:
        print(f"Error parsing JSON configuration file: {e}")
        exit(1)
        
    # Verify if the folder exists
    if not os.path.isdir(dbf_folder):
        print(f"The folder {dbf_folder} does not exist.")
        exit(1)
        
    # Load skip list
    skip_list = load_skip_list()
    
    # Load skip configuration for files marked as "SKIP"
    skip_files_from_config = load_skip_config(skip_config_path)
    
    # Drop tables in the database for files marked as "SKIP" to manage space
    drop_skipped_tables(db_config, skip_files_from_config)
    
    # List all .dbf files in the folder, excluding already processed files and those marked as SKIP
    dbf_files = [f for f in os.listdir(dbf_folder)
                if f.lower().endswith('.dbf') and f not in skip_list and f not in skip_files_from_config]
                
    if not dbf_files:
        print(f"No new .dbf files to process in the folder {dbf_folder}.")
        exit(0)
        
    failed_files = [] # Track files that failed in this run
    
    for dbf_file in dbf_files:
        if dbf_file in skip_files_from_config:
            print(f"Skipping file {dbf_file} as it is marked as 'SKIP' in the configuration.")
            continue
            
        try:
            full_path = os.path.join(dbf_folder, dbf_file)
            table_name = os.path.splitext(dbf_file)[0] # Use file name without extension as table name
            
            print(f"\nProcessing {dbf_file}...")
            
            # Read the .dbf file with custom field parser and ignore missing memo files
            dbf_table = DBF(full_path, encoding='utf-8', char_decode_errors='replace',
                          parserclass=CustomFieldParser, ignore_missing_memofile=True)
            
            # Generate the CREATE TABLE statement
            create_table_sql = generate_create_table_sql(dbf_table, table_name)
            
            # Get column count from the DBF file
            dbf_column_count = len(dbf_table.fields)
            dbf_row_count = len(dbf_table)
            
            # Check if table exists
            if table_exists(db_config, table_name):
                print(f"Table '{table_name}' exists in the database.")
                
                # Get column and row count from the database table
                db_column_count = get_table_column_count(db_config, table_name)
                db_row_count = get_table_row_count(db_config, table_name)
                
                # Compare counts
                if db_column_count == dbf_column_count and db_row_count == dbf_row_count:
                    print(f"Column and row counts match for table '{table_name}'. Skipping data ingestion.")
                    continue # Skip to the next DBF file
                else:
                    clear_table(db_config, table_name)
                    insert_records(db_config, dbf_table, table_name, batch_size=batch_size, max_retries=max_retries)
            else:
                create_table(db_config, create_table_sql, table_name)
                insert_records(db_config, dbf_table, table_name, batch_size=batch_size, max_retries=max_retries)
                
            # Update skip list
            skip_list.add(dbf_file)
            update_skip_list(skip_list)
            
        except Exception as e:
            error_message = f"Error processing file {dbf_file}: {traceback.format_exc()}"
            log_error(dbf_file, error_message)
            print(f"An error occurred while processing {dbf_file}. Check {ERROR_LOG_PATH} for details.")
            failed_files.append(dbf_file)
            continue # Proceed to the next file
            
    print("Processing complete.")
    
    if failed_files:
        print(f"\nThe following files failed to process: {failed_files}")
    
    # Prompt to clear skip list
    if skip_list:
        clear = input("Do you want to clear the skip list? (y/n): ").strip().lower()
        if clear == 'y':
            skip_list.clear()
            update_skip_list(skip_list)
            print("Skip list cleared.")
        else:
            print(f"Skip list retained: {list(skip_list)}")
