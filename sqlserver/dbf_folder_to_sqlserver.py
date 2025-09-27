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

# Constants
SKIP_FILE_PATH = "Skip_files.json"
ERROR_LOG_PATH = "errors.log"
def detect_unique_keys(dbf_path, chunk_size=100000, sample_size=None):
    """Identify columns with unique values in a DBF file using memory-efficient chunking."""
    print(f"Analyzing unique keys in {dbf_path}...")
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
              parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    # Get total records and column names first
    total_records = len(dbf)
    if total_records == 0:
        return []
    
    # For extremely large files, consider sampling
    if sample_size and total_records > sample_size:
        print(f"Large file detected ({total_records} rows). Using sampling approach...")
        return detect_unique_keys_sampling(dbf_path, sample_size)
    
    # Process in chunks to avoid memory issues
    print(f"Processing {total_records} records in chunks of {chunk_size}...")
    
    # Initialize sets to track unique values for each column
    field_names = [field.name for field in dbf.fields]
    unique_value_counts = {field: set() for field in field_names}
    potential_unique_fields = set(field_names)
    
    # Process the file in chunks
    processed = 0
    for i in range(0, total_records, chunk_size):
        if not potential_unique_fields:
            print("No potential unique fields remaining. Stopping early.")
            break
            
        # Only process a chunk of records
        chunk_end = min(i + chunk_size, total_records)
        chunk_records = list(itertools.islice(dbf, i, chunk_end))
        chunk_df = pd.DataFrame(chunk_records)
        
        # Update our potential unique fields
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
    
    # Final verification - make sure our counts match expected
    unique_columns = []
    for field in potential_unique_fields:
        if len(unique_value_counts[field]) == total_records:
            unique_columns.append(field)
    
    return unique_columns

    
def detect_unique_keys_sampling(dbf_path, sample_size=100000):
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
        end_point = min(start_point + sample_size_per_point, total_records)
        sample_chunk = list(itertools.islice(dbf, start_point, end_point))
        samples.extend(sample_chunk)
    
    # Create DataFrame from samples
    df = pd.DataFrame(samples)
    
    # Find columns with unique values in the sample
    unique_candidates = []
    for column in df.columns:
        if df[column].nunique() == len(df) and df[column].notna().all():
            unique_candidates.append(column)
    
    print(f"Found {len(unique_candidates)} potential unique columns from sampling.")
    return unique_candidates

def detect_unique_keys_sql(dbf_path, chunk_size=100000):
    """Use SQLite to analyze uniqueness in very large files."""
    import sqlite3
    
    print(f"Using SQLite for unique key analysis of {dbf_path}...")
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
              parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    # Create temporary SQLite database
    with tempfile.NamedTemporaryFile(suffix='.db') as temp_db:
        conn = sqlite3.connect(temp_db.name)
        
        # Get field definitions
        field_names = [field.name for field in dbf.fields]
        field_defs = ', '.join([f'"{name}" TEXT' for name in field_names])
        
        # Create table
        conn.execute(f'CREATE TABLE temp_table ({field_defs})')
        
        # Insert data in chunks
        for i in range(0, len(dbf), chunk_size):
            chunk = list(itertools.islice(dbf, i, i + chunk_size))
            if not chunk:
                break
                
            df_chunk = pd.DataFrame(chunk)
            df_chunk.to_sql('temp_table', conn, if_exists='append', index=False)
        
        # Check uniqueness for each column
        unique_columns = []
        for column in field_names:
            try:
                cursor = conn.execute(f'SELECT COUNT(*) FROM temp_table GROUP BY "{column}" HAVING COUNT(*) > 1 LIMIT 1')
                if not cursor.fetchone():
                    # No groups with count > 1 means all values are unique
                    unique_columns.append(column)
            except:
                # Skip columns with issues
                continue
                
        conn.close()
        
    return unique_columns

def analyze_keys(dbf_path):
    """Choose appropriate method based on file size"""
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
             parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    record_count = len(dbf)
    file_name = os.path.basename(dbf_path)
    
    print(f"Analyzing {file_name}: {record_count} records")
    
    if record_count > 5000000:  # 5 million+
        print(f"Using SQL-based approach for large file {file_name}")
        return detect_unique_keys_sql(dbf_path)
    elif record_count > 1000000:  # 1 million+
        print(f"Using chunked approach for medium file {file_name}")
        return detect_unique_keys(dbf_path, chunk_size=100000, sample_size=500000)
    else:
        return detect_unique_keys(dbf_path)  # Original method for smaller files

def console_analyze_keys(dbf_folder):
    """Analyze and display potential key constraints in the console."""
    print("\n=== Key Analysis Report ===\n")
    
    dbf_files = [f for f in os.listdir(dbf_folder) if f.lower().endswith('.dbf')]
    dbf_files_dict = {os.path.splitext(f)[0]: os.path.join(dbf_folder, f) for f in dbf_files}
    
    # Modified to use analyze_keys indirectly through modified infer_foreign_keys
    foreign_keys, primary_keys_by_table, unique_keys_by_table = infer_foreign_keys(dbf_files_dict)
    
    # Display results
    print("\n--- Primary Key Candidates ---")
    for table_name, columns in sorted(primary_keys_by_table.items()):
        if columns:
            print(f"\nTable: {table_name}")
            for col in columns:
                print(f" - {col}")
    
    print("\n--- Unique Key Candidates ---")
    for table_name, columns in sorted(unique_keys_by_table.items()):
        pks = primary_keys_by_table.get(table_name, [])
        unique_only = [col for col in columns if col not in pks]
        if unique_only:
            print(f"\nTable: {table_name}")
            for col in unique_only:
                print(f" - {col}")
    
    print("\n--- Foreign Key Candidates ---")
    for table_name, fk_list in sorted(foreign_keys.items()):
        if fk_list:
            print(f"\nTable: {table_name}")
            for fk_col, parent_table, parent_col in fk_list:
                print(f" - {fk_col} → {parent_table}.{parent_col}")
    
    print("\nAnalysis complete. These are candidate keys based on data patterns and naming conventions.")
    print("Review carefully before implementing as actual database constraints.\n")


def detect_unique_keys_sql(dbf_path, chunk_size=100000):
    """Use SQLite to analyze uniqueness in very large files."""
    import sqlite3
    
    print(f"Using SQLite for unique key analysis of {dbf_path}...")
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
              parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    # Create temporary SQLite database
    with tempfile.NamedTemporaryFile(suffix='.db') as temp_db:
        conn = sqlite3.connect(temp_db.name)
        
        # Get field definitions
        field_names = [field.name for field in dbf.fields]
        field_defs = ', '.join([f'"{name}" TEXT' for name in field_names])
        
        # Create table
        conn.execute(f'CREATE TABLE temp_table ({field_defs})')
        
        # Insert data in chunks
        for i in range(0, len(dbf), chunk_size):
            chunk = list(itertools.islice(dbf, i, i + chunk_size))
            if not chunk:
                break
                
            df_chunk = pd.DataFrame(chunk)
            df_chunk.to_sql('temp_table', conn, if_exists='append', index=False)
        
        # Check uniqueness for each column
        unique_columns = []
        for column in field_names:
            try:
                cursor = conn.execute(f'SELECT COUNT(*) FROM temp_table GROUP BY "{column}" HAVING COUNT(*) > 1 LIMIT 1')
                if not cursor.fetchone():
                    # No groups with count > 1 means all values are unique
                    unique_columns.append(column)
            except:
                # Skip columns with issues
                continue
                
        conn.close()
        
    return unique_columns


def detect_primary_keys(dbf_path):
    """Identify potential primary key columns based on naming patterns and uniqueness."""
    table_name = os.path.splitext(os.path.basename(dbf_path))[0].upper()
    unique_keys = detect_unique_keys(dbf_path)
    
    if not unique_keys:
        return []
    
    # Priority candidates for primary keys
    primary_candidates = []
    
    # Check columns that match table name or common PK patterns
    for column in unique_keys:
        col_upper = column.upper()
        if (col_upper == table_name or 
            col_upper == f"{table_name}ID" or
            col_upper.endswith('ID') or 
            col_upper.endswith('NUM') or
            col_upper in ['RECNUM', 'ID', 'KEY']):
            primary_candidates.append(column)
    
    # If no matches by naming convention, use the first unique column
    if not primary_candidates and unique_keys:
        primary_candidates.append(unique_keys[0])
    
    return primary_candidates

def infer_foreign_keys(dbf_files_dict):
    """Analyze relationships between DBF files to identify potential foreign keys."""
    print("Analyzing potential foreign key relationships...")
    
    foreign_keys = defaultdict(list)
    
    # First identify all unique key candidates in each table
    unique_keys_by_table = {}
    primary_keys_by_table = {}
    
    for table_name, dbf_path in dbf_files_dict.items():
        # Use analyze_keys instead of detect_unique_keys directly
        unique_keys_by_table[table_name] = analyze_keys(dbf_path)
        
        # Pass the detected unique keys to avoid re-analyzing the file
        table_name_upper = os.path.splitext(os.path.basename(dbf_path))[0].upper()
        unique_keys = unique_keys_by_table[table_name]
        
        # Find primary key candidates from the unique keys
        primary_candidates = []
        for column in unique_keys:
            col_upper = column.upper()
            if (col_upper == table_name_upper or 
                col_upper == f"{table_name_upper}ID" or 
                col_upper.endswith('ID') or 
                col_upper.endswith('NUM') or
                col_upper in ['RECNUM', 'ID', 'KEY']):
                primary_candidates.append(column)
        
        if not primary_candidates and unique_keys:
            primary_candidates.append(unique_keys[0])
            
        primary_keys_by_table[table_name] = primary_candidates
        
    # Add known special cases for problem tables
    add_special_case_keys(primary_keys_by_table, unique_keys_by_table)
    
    # Look for columns in other tables that might reference these keys
    for child_table, child_path in dbf_files_dict.items():
        child_dbf = DBF(child_path, encoding='utf-8', char_decode_errors='replace',
                       parserclass=CustomFieldParser, ignore_missing_memofile=True)
        child_columns = [field.name for field in child_dbf.fields]
        
        for parent_table, parent_keys in unique_keys_by_table.items():
            if parent_table == child_table:
                continue # Skip self-references
            
            for parent_key in parent_keys:
                # Check for column name matches or naming patterns like tablename_id
                for child_column in child_columns:
                    if (child_column == parent_key or
                        child_column.lower() == f"{parent_table.lower()}_id" or
                        child_column.lower() == f"{parent_table.lower()}id"):
                        
                        # Only add if the parent column is a primary key or has a unique constraint
                        if parent_key in primary_keys_by_table.get(parent_table, []) or parent_key in unique_keys_by_table.get(parent_table, []):
                            foreign_keys[child_table].append((child_column, parent_table, parent_key))
    
    return foreign_keys, primary_keys_by_table, unique_keys_by_table

def add_special_case_keys(primary_keys_by_table, unique_keys_by_table):
    """Add special case handling for tables mentioned in error messages."""
    special_cases = {
        'BKCHAP': ['BKCHAP'],
        'btermindet': ['BTERMINDET'],
        'clitic': ['IACCTYP', 'LEMMA'],  # Composite key
        'clitics': ['IACCTYP', 'LEMMA'],  # Composite key
        'cnstmenu': ['CNSTSNUM'],
        'ehfuncderiv2': ['EHFUNCDERIV2'],
        'hgrel': ['HREL'],
        'KAIREP': ['KAIREP'],
        'lxstructyp': ['LXSTRUCTYP'],
        'MSCJUGPPRT': ['MSCJUGPPRT'],
        'PARS71': ['PARS71'],
        'redundold': ['REDUNDOLD'],
        'structyp': ['STRUCTYP'],
        'SUBDECL3G_TERMIN': ['SUBDECL3G_TERMIN'],
        'SYSTCOL': ['SYSTCOL'],
        'term': ['TERM'],
        'TOCOUTLIN': ['TOCOUTLIN'],
        'vpfcord': ['VPFCORD'],
        'vpfcs': ['VPFCS']
    }
    
    for table, pk_columns in special_cases.items():
        if table in primary_keys_by_table:
            primary_keys_by_table[table] = pk_columns
            
            # Also ensure these are marked as unique
            if table in unique_keys_by_table:
                for col in pk_columns:
                    if col not in unique_keys_by_table[table]:
                        unique_keys_by_table[table].append(col)

def generate_constraint_sql(table_name, primary_keys, unique_keys, foreign_keys):
    """Generate SQL statements for adding constraints to existing tables."""
    sql_statements = []
    
    # Primary Key handling with data validation
    for pk in primary_keys:
        pk_sql = f"""
BEGIN TRY
    -- Check for NULL values
    IF EXISTS (SELECT 1 FROM [{table_name}] WHERE [{pk}] IS NULL)
    BEGIN
        PRINT 'Error: NULL values found in {table_name}.{pk}. Cannot create primary key.';
        THROW 51000, 'Null values in primary key column', 1;
    END
    
    -- Check for duplicates
    IF EXISTS (
        SELECT [{pk}]
        FROM [{table_name}]
        GROUP BY [{pk}]
        HAVING COUNT(*) > 1
    )
    BEGIN
        PRINT 'Error: Duplicate values found in {table_name}.{pk}. Cannot create primary key.';
        THROW 51000, 'Duplicate values in primary key column', 1;
    END
    
    -- Alter column to NOT NULL if needed
    IF COLUMNPROPERTY(OBJECT_ID('{table_name}'), '{pk}', 'AllowsNull') = 1
    BEGIN
        ALTER TABLE [{table_name}] ALTER COLUMN [{pk}] NVARCHAR(255) NOT NULL;
    END
    
    -- Add primary key constraint
    IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'PK_{table_name}')
        ALTER TABLE [{table_name}] ADD CONSTRAINT [PK_{table_name}] PRIMARY KEY ([{pk}]);
END TRY
BEGIN CATCH
    PRINT 'Error setting primary key on {table_name}: ' + ERROR_MESSAGE();
END CATCH
GO"""
        sql_statements.append(pk_sql)

    # Unique Key handling
    for uk in unique_keys:
        uk_sql = f"""
BEGIN TRY
    -- Check for duplicates (excluding NULLs)
    IF EXISTS (
        SELECT [{uk}]
        FROM [{table_name}]
        WHERE [{uk}] IS NOT NULL
        GROUP BY [{uk}]
        HAVING COUNT(*) > 1
    )
    BEGIN
        PRINT 'Error: Duplicate values found in {table_name}.{uk}. Cannot create unique constraint.';
        THROW 51000, 'Duplicate values in unique key column', 1;
    END
    
    -- Add unique constraint
    IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = 'UQ_{table_name}_{uk}')
        ALTER TABLE [{table_name}] ADD CONSTRAINT [UQ_{table_name}_{uk}] UNIQUE ([{uk}]);
END TRY
BEGIN CATCH
    PRINT 'Error setting unique constraint on {table_name}: ' + ERROR_MESSAGE();
END CATCH
GO"""
        sql_statements.append(uk_sql)

    # Foreign Key handling with NOCHECK
    for fk_col, parent_table, parent_col in foreign_keys:
        fk_sql = f"""
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = 'FK_{table_name}_{fk_col}')
BEGIN
    ALTER TABLE [{table_name}] WITH NOCHECK ADD CONSTRAINT [FK_{table_name}_{fk_col}] 
    FOREIGN KEY ([{fk_col}]) REFERENCES [{parent_table}]([{parent_col}]);
    PRINT 'Created FK constraint FK_{table_name}_{fk_col} (not trusted)';
END
GO"""
        sql_statements.append(fk_sql)

    return sql_statements
    
def create_sql_scripts(db_config, dbf_folder, output_path, analyze_keys=False):
    """Generate SQL scripts for table creation and key constraints."""
    os.makedirs(output_path, exist_ok=True)
    
    dbf_files = [f for f in os.listdir(dbf_folder) if f.lower().endswith('.dbf')]
    dbf_files_dict = {os.path.splitext(f)[0]: os.path.join(dbf_folder, f) for f in dbf_files}
    
    # Generate table creation scripts
    table_creation_script = os.path.join(output_path, "01_create_tables.sql")
    with open(table_creation_script, 'w') as f:
        f.write("-- SQL Server table creation script\n\n")
        
        for dbf_file in dbf_files:
            full_path = os.path.join(dbf_folder, dbf_file)
            table_name = os.path.splitext(dbf_file)[0]
            print(f"Generating creation script for {table_name}...")
            
            dbf_table = DBF(full_path, encoding='utf-8', char_decode_errors='replace',
                           parserclass=CustomFieldParser, ignore_missing_memofile=True)
            
            create_table_sql = generate_create_table_sql(dbf_table, table_name)
            
            f.write(f"IF NOT EXISTS (SELECT * FROM sys.tables WHERE name = '{table_name}')\nBEGIN\n")
            f.write(create_table_sql)
            f.write("END\nGO\n\n")
    
    print(f"Table creation script generated: {table_creation_script}")
    
    # Generate constraint scripts if requested
    if analyze_keys:
        foreign_keys, primary_keys_by_table, unique_keys_by_table = infer_foreign_keys(dbf_files_dict)
        
        constraints_script = os.path.join(output_path, "02_add_constraints.sql")
        with open(constraints_script, 'w') as f:
            f.write("-- SQL Server constraint creation script\n\n")
            
            # FIRST: Generate all PRIMARY KEY constraints
            f.write("-- PRIMARY KEY CONSTRAINTS\n")
            for table_name in sorted(dbf_files_dict.keys()):
                pks = primary_keys_by_table.get(table_name, [])
                if pks:
                    f.write(f"-- Primary Key constraint for table [{table_name}]\n")
                    pk_sqls = generate_constraint_sql(table_name, pks, [], [])
                    for sql in pk_sqls:
                        f.write(sql + "\nGO\n\n")
            
            # SECOND: Generate all UNIQUE constraints
            f.write("-- UNIQUE CONSTRAINTS\n")
            for table_name in sorted(dbf_files_dict.keys()):
                pks = primary_keys_by_table.get(table_name, [])
                uks = [col for col in unique_keys_by_table.get(table_name, []) if col not in pks]
                if uks:
                    f.write(f"-- Unique constraints for table [{table_name}]\n")
                    uk_sqls = generate_constraint_sql(table_name, [], uks, [])
                    for sql in uk_sqls:
                        f.write(sql + "\nGO\n\n")
            
            # THIRD: Generate all FOREIGN KEY constraints
            f.write("-- FOREIGN KEY CONSTRAINTS\n")
            for table_name in sorted(dbf_files_dict.keys()):
                fks = foreign_keys.get(table_name, [])
                if fks:
                    f.write(f"-- Foreign Key constraints for table [{table_name}]\n")
                    fk_sqls = generate_constraint_sql(table_name, [], [], fks)
                    for sql in fk_sqls:
                        f.write(sql + "\nGO\n\n")
        
        print(f"Constraint script generated: {constraints_script}")
        
        # Generate summary report
        summary_file = os.path.join(output_path, "key_analysis_summary.csv")
        
        # Create a list to accumulate summary data
        summary_data = []
        
        for table_name in sorted(dbf_files_dict.keys()):
            # Add primary keys
            for pk in primary_keys_by_table.get(table_name, []):
                summary_data.append({
                    "Table": table_name,
                    "Column": pk,
                    "Constraint Type": "PRIMARY KEY",
                    "Referenced Table": "",
                    "Referenced Column": ""
                })
            
            # Add unique keys (excluding those that are already primary keys)
            pks = primary_keys_by_table.get(table_name, [])
            for uk in [col for col in unique_keys_by_table.get(table_name, []) if col not in pks]:
                summary_data.append({
                    "Table": table_name,
                    "Column": uk,
                    "Constraint Type": "UNIQUE",
                    "Referenced Table": "",
                    "Referenced Column": ""
                })
            
            # Add foreign keys
            for fk_col, parent_table, parent_col in foreign_keys.get(table_name, []):
                summary_data.append({
                    "Table": table_name,
                    "Column": fk_col,
                    "Constraint Type": "FOREIGN KEY",
                    "Referenced Table": parent_table,
                    "Referenced Column": parent_col
                })
        
        # Create DataFrame from the accumulated data
        summary_df = pd.DataFrame(summary_data)
        summary_df.to_csv(summary_file, index=False)
        
        print(f"Key analysis summary generated: {summary_file}")

def console_analyze_keys(dbf_folder):
    """Analyze and display potential key constraints in the console."""
    print("\n=== Key Analysis Report ===\n")
    
    dbf_files = [f for f in os.listdir(dbf_folder) if f.lower().endswith('.dbf')]
    dbf_files_dict = {os.path.splitext(f)[0]: os.path.join(dbf_folder, f) for f in dbf_files}
    
    # Analyze keys
    foreign_keys, primary_keys_by_table, unique_keys_by_table = infer_foreign_keys(dbf_files_dict)
    
    # Display results
    print("\n--- Primary Key Candidates ---")
    for table_name, columns in sorted(primary_keys_by_table.items()):
        if columns:
            print(f"\nTable: {table_name}")
            for col in columns:
                print(f" - {col}")
    
    print("\n--- Unique Key Candidates ---")
    for table_name, columns in sorted(unique_keys_by_table.items()):
        pks = primary_keys_by_table.get(table_name, [])
        unique_only = [col for col in columns if col not in pks]
        if unique_only:
            print(f"\nTable: {table_name}")
            for col in unique_only:
                print(f" - {col}")
    
    print("\n--- Foreign Key Candidates ---")
    for table_name, fk_list in sorted(foreign_keys.items()):
        if fk_list:
            print(f"\nTable: {table_name}")
            for fk_col, parent_table, parent_col in fk_list:
                print(f" - {fk_col} → {parent_table}.{parent_col}")
    
    print("\nAnalysis complete. These are candidate keys based on data patterns and naming conventions.")
    print("Review carefully before implementing as actual database constraints.\n")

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

def convert_to_sql_inserts(dbf_folder, output_dir, batch_size=500, analyze_keys=False):
    """
    Generate SQL INSERT statements from DBF files and write them to SQL files
    """
    # Get list of DBF files
    dbf_files = [os.path.join(dbf_folder, f) for f in os.listdir(dbf_folder) 
                if f.lower().endswith('.dbf')]
                
    os.makedirs(output_dir, exist_ok=True)
    current_file = 1
    
    for dbf_path in dbf_files:
        table_name = os.path.splitext(os.path.basename(dbf_path))[0]
        
        try:
            # This function assumes clean_table_name() exists
            cleaned_table = table_name.replace(' ', '_')
            
            dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
                      parserclass=CustomFieldParser, ignore_missing_memofile=True)
            
            if len(dbf) == 0:
                continue
                
            # Process in batches
            # Assuming convert() function exists to handle encoding
            # If not, you can create a simplified version that handles string conversion
            def convert_value(val):
                if isinstance(val, bytes):
                    return val.decode('utf-8', errors='replace')
                return str(val) if val is not None else None
            
            # Get columns (excluding any special columns like _nullflags)
            columns = [field.name for field in dbf.fields]
            columns_str = ', '.join(f'[{col}]' for col in columns)
            
            # Process records in batches
            records = list(dbf)
            for i in range(0, len(records), batch_size):
                batch_records = records[i:i+batch_size]
                
                # Generate INSERT statements for this batch
                sql_statements_list = []
                for record in batch_records:
                    values = []
                    for col in columns:
                        val = record.get(col)
                        if val is None:
                            values.append('NULL')
                        else:
                            val = convert_value(val)
                            values.append(f"N'{val}'")
                    
                    values_str = ', '.join(values)
                    sql = f"INSERT INTO [{cleaned_table}] ({columns_str}) VALUES ({values_str});\n"
                    sql_statements_list.append({'sql': sql})
                
                # Write batch to file
                if sql_statements_list:
                    # Create DataFrame once from all collected statements
                    sql_df = pd.DataFrame(sql_statements_list)
                    filename = os.path.join(output_dir, f'03_insert_data_{current_file:03d}.sql')
                    sql_df.to_csv(filename, index=False, header=False, encoding='utf-8')
                    current_file += 1
                    
        except Exception as e:
            print(f"Error processing {dbf_path}: {e}")
            continue

def main():
    """Main function to parse arguments and run the script."""
    # Make ERROR_LOG_PATH accessible for modification
    global ERROR_LOG_PATH
    
    parser = argparse.ArgumentParser(description='Convert DBF files to SQL Server tables.')
    parser.add_argument('dbf_folder', help='Folder path containing DBF files')
    parser.add_argument('--config', help='Path to database configuration JSON file')
    parser.add_argument('--batch-size', type=int, default=500, help='Batch size for inserting records')
    parser.add_argument('--mode', choices=['execute', 'script'], default='execute', 
                        help='Whether to execute SQL commands directly or create SQL script files')
    parser.add_argument('--output', default='sql_output', help='Output directory for SQL scripts')
    parser.add_argument('--analyze-keys', action='store_true', help='Analyze and display key relationships')
    parser.add_argument('--config-csv', help='Path to configuration CSV file with Skip/Include status for files')
    parser.add_argument('--error-log', help=f'Path to error log file (default: {ERROR_LOG_PATH})')
    
    args = parser.parse_args()
    
    # Assign custom error log path if provided
    if args.error_log:
        ERROR_LOG_PATH = args.error_log
    
    # Handle database configuration if needed
    db_config = None
    if args.config:
        try:
            with open(args.config, 'r') as f:
                db_config = json.load(f)
        except Exception as e:
            print(f"Error loading database configuration: {e}")
            return 1
            
    # Process based on mode
    if args.mode == 'script':
        print(f"Generating SQL scripts in {args.output} directory...")
        if args.analyze_keys:
            print("Key analysis enabled, will generate constraint scripts.")
        
        create_sql_scripts(db_config, args.dbf_folder, args.output, args.analyze_keys)
        
        print("SQL script generation complete.")
        return 0
        
    elif args.mode == 'execute':
        if not db_config:
            print("Database configuration is required for execute mode.")
            return 1
            
        print(f"Processing DBF files from {args.dbf_folder}...")
        
        # Load skip list if using a configuration file
        skip_list = set()
        if args.config_csv:
            skip_list = load_skip_config(args.config_csv)
        else:
            skip_list = load_skip_list()
            
        dbf_files = [f for f in os.listdir(args.dbf_folder) if f.lower().endswith('.dbf')]
        processed_count = 0
        
        for dbf_file in dbf_files:
            if dbf_file in skip_list:
                print(f"Skipping {dbf_file} (in skip list)")
                continue
                
            full_path = os.path.join(args.dbf_folder, dbf_file)
            table_name = os.path.splitext(dbf_file)[0]
            
            print(f"\nProcessing {dbf_file}...")
            
            try:
                dbf_table = DBF(full_path, encoding='utf-8', char_decode_errors='replace',
                              parserclass=CustomFieldParser, ignore_missing_memofile=True)
                              
                if not table_exists(db_config, table_name):
                    create_table_sql = generate_create_table_sql(dbf_table, table_name)
                    create_table(db_config, create_table_sql, table_name)
                    print(f"Created table: {table_name}")
                else:
                    print(f"Table {table_name} already exists.")
                    db_column_count = get_table_column_count(db_config, table_name)
                    if db_column_count != len(dbf_table.fields):
                        print(f"Warning: Column count mismatch. DBF: {len(dbf_table.fields)}, Database: {db_column_count}")
                    
                    # Check if table has data
                    row_count = get_table_row_count(db_config, table_name)
                    if row_count and row_count > 0:
                        print(f"Table contains {row_count} records. Clearing table...")
                        clear_table(db_config, table_name)
                    
                insert_records(db_config, dbf_table, table_name, args.batch_size)
                processed_count += 1
                
                # Add to skip list
                skip_list.add(dbf_file)
                update_skip_list(skip_list)
                
            except Exception as e:
                error_details = traceback.format_exc()
                log_error(dbf_file, error_details)
                print(f"Error processing {dbf_file}: {e}")
                print(f"See {ERROR_LOG_PATH} for details.")
                
        print(f"\nProcessing complete. {processed_count} files processed.")
        
        # Key analysis in execute mode
        if args.analyze_keys:
            console_analyze_keys(args.dbf_folder)

        # Final skip list handling
        if skip_list:
            clear = input("Clear skip list? (y/n): ").lower().strip()
            if clear == 'y':
                skip_list.clear()
                update_skip_list(skip_list)
                print("Skip list cleared.")
    
    return 0

if __name__ == "__main__":
    sys.exit(main())

