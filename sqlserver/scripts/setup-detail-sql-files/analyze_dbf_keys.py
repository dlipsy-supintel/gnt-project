from dbfread import DBF, FieldParser
import os
import pandas as pd
from collections import defaultdict
import argparse
from tqdm import tqdm
import json

class CustomFieldParser(FieldParser):
    def parseC(self, field, data):
        try:
            return data.decode('utf-8')
        except UnicodeDecodeError:
            return data.decode('utf-8', errors='replace')

def detect_unique_keys(dbf_path, chunk_size=100000):
    """Identify columns with unique values in a DBF file using memory-efficient chunking."""
    print(f"Analyzing unique keys in {dbf_path}...")
    dbf = DBF(dbf_path, encoding='utf-8', char_decode_errors='replace',
              parserclass=CustomFieldParser, ignore_missing_memofile=True)
    
    total_records = len(dbf)
    if total_records == 0:
        return []
    
    field_names = [field.name for field in dbf.fields]
    unique_value_counts = {field: set() for field in field_names}
    potential_unique_fields = set(field_names)
    
    processed = 0
    for i in range(0, total_records, chunk_size):
        if not potential_unique_fields:
            break
            
        chunk_end = min(i + chunk_size, total_records)
        chunk_records = list(dbf)[i:chunk_end]
        chunk_df = pd.DataFrame(chunk_records)
        
        for field in list(potential_unique_fields):
            if field not in chunk_df.columns:
                potential_unique_fields.remove(field)
                continue
                
            column_values = chunk_df[field].dropna()
            if len(column_values) != len(column_values.unique()):
                potential_unique_fields.remove(field)
            else:
                unique_value_counts[field].update(column_values)
                if len(unique_value_counts[field]) < processed + len(column_values):
                    potential_unique_fields.remove(field)
        
        processed += len(chunk_df)
        print(f"Processed {processed}/{total_records} records. {len(potential_unique_fields)} potential unique columns remaining.")
    
    unique_columns = []
    for field in potential_unique_fields:
        if len(unique_value_counts[field]) == total_records:
            unique_columns.append(field)
    
    return unique_columns

def detect_primary_keys(dbf_path):
    """Identify potential primary key columns based on naming patterns and uniqueness."""
    table_name = os.path.splitext(os.path.basename(dbf_path))[0].upper()
    unique_keys = detect_unique_keys(dbf_path)
    
    if not unique_keys:
        return []
    
    primary_candidates = []
    
    for column in unique_keys:
        col_upper = column.upper()
        if (col_upper == table_name or 
            col_upper == f"{table_name}ID" or
            col_upper.endswith('ID') or 
            col_upper.endswith('NUM') or
            col_upper in ['RECNUM', 'ID', 'KEY']):
            primary_candidates.append(column)
    
    if not primary_candidates and unique_keys:
        primary_candidates.append(unique_keys[0])
    
    return primary_candidates

def infer_foreign_keys(dbf_files_dict):
    """Analyze relationships between DBF files to identify potential foreign keys."""
    print("Analyzing potential foreign key relationships...")
    
    foreign_keys = defaultdict(list)
    unique_keys_by_table = {}
    primary_keys_by_table = {}
    
    # First identify all unique key candidates in each table
    for table_name, dbf_path in dbf_files_dict.items():
        unique_keys_by_table[table_name] = detect_unique_keys(dbf_path)
        primary_keys_by_table[table_name] = detect_primary_keys(dbf_path)
    
    # Add known special cases
    add_special_case_keys(primary_keys_by_table, unique_keys_by_table)
    
    # Look for columns in other tables that might reference these keys
    for child_table, child_path in dbf_files_dict.items():
        child_dbf = DBF(child_path, encoding='utf-8', char_decode_errors='replace',
                       parserclass=CustomFieldParser, ignore_missing_memofile=True)
        child_columns = [field.name for field in child_dbf.fields]
        
        for parent_table, parent_keys in unique_keys_by_table.items():
            if parent_table == child_table:
                continue
            
            for parent_key in parent_keys:
                for child_column in child_columns:
                    if (child_column == parent_key or
                        child_column.lower() == f"{parent_table.lower()}_id" or
                        child_column.lower() == f"{parent_table.lower()}id"):
                        
                        if parent_key in primary_keys_by_table.get(parent_table, []) or parent_key in unique_keys_by_table.get(parent_table, []):
                            foreign_keys[child_table].append((child_column, parent_table, parent_key))
    
    return foreign_keys, primary_keys_by_table, unique_keys_by_table

def add_special_case_keys(primary_keys_by_table, unique_keys_by_table):
    """Add special case handling for known tables."""
    special_cases = {
        'BKCHAP': ['BKCHAP'],
        'btermindet': ['BTERMINDET'],
        'clitic': ['IACCTYP', 'LEMMA'],
        'clitics': ['IACCTYP', 'LEMMA'],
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
            if table in unique_keys_by_table:
                for col in pk_columns:
                    if col not in unique_keys_by_table[table]:
                        unique_keys_by_table[table].append(col)

def analyze_dbf_keys(dbf_folder, output_file=None):
    """Analyze and display potential key constraints in the DBF files."""
    print("\n=== DBF Key Analysis Report ===\n")
    
    dbf_files = [f for f in os.listdir(dbf_folder) if f.lower().endswith('.dbf')]
    dbf_files_dict = {os.path.splitext(f)[0]: os.path.join(dbf_folder, f) for f in dbf_files}
    
    foreign_keys, primary_keys_by_table, unique_keys_by_table = infer_foreign_keys(dbf_files_dict)
    
    # Create a list to store all key information
    key_data = []
    
    # Process primary keys
    for table_name, columns in sorted(primary_keys_by_table.items()):
        if columns:
            for col in columns:
                key_data.append({
                    "Table": table_name,
                    "Column": col,
                    "Constraint Type": "PRIMARY KEY",
                    "Referenced Table": "",
                    "Referenced Column": ""
                })
    
    # Process unique keys (excluding those that are already primary keys)
    for table_name, columns in sorted(unique_keys_by_table.items()):
        pks = primary_keys_by_table.get(table_name, [])
        unique_only = [col for col in columns if col not in pks]
        if unique_only:
            for col in unique_only:
                key_data.append({
                    "Table": table_name,
                    "Column": col,
                    "Constraint Type": "UNIQUE",
                    "Referenced Table": "",
                    "Referenced Column": ""
                })
    
    # Process foreign keys
    for table_name, fk_list in sorted(foreign_keys.items()):
        if fk_list:
            for fk_col, parent_table, parent_col in fk_list:
                key_data.append({
                    "Table": table_name,
                    "Column": fk_col,
                    "Constraint Type": "FOREIGN KEY",
                    "Referenced Table": parent_table,
                    "Referenced Column": parent_col
                })
    
    # Create DataFrame and save to CSV if output file specified
    if output_file:
        df = pd.DataFrame(key_data)
        df.to_csv(output_file, index=False)
        print(f"\nKey analysis results saved to: {output_file}")
    
    # Print summary to console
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
    
    return key_data

def main():
    parser = argparse.ArgumentParser(description='Analyze DBF files for primary and foreign keys.')
    parser.add_argument('dbf_folder', help='Folder path containing DBF files')
    parser.add_argument('--output', help='Output CSV file path for key analysis results')
    
    args = parser.parse_args()
    
    if not os.path.exists(args.dbf_folder):
        print(f"Error: Directory {args.dbf_folder} does not exist.")
        return 1
    
    analyze_dbf_keys(args.dbf_folder, args.output)
    return 0

if __name__ == "__main__":
    import sys
    sys.exit(main()) 