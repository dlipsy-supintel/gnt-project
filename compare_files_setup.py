import os
import argparse
import pandas as pd

def compare_directories(directory1, directory2, dbf_list_path):
    # Load DBF list CSV
    try:
        dbf_list_df = pd.read_csv(dbf_list_path)
        # Convert the list of files to keep to lowercase and strip any extra whitespace
        dbf_files_to_include = {file.strip().lower() for file in dbf_list_df.iloc[:, 0].tolist()}
    except Exception as e:
        print(f"Error loading DBF list: {e}")
        return
    
    # Initialize sets for files in directories
    dir1_files = set()
    dir2_files = set()

    # Collect files in directory 1
    for root, _, files in os.walk(os.path.expanduser(directory1)):
        for file in files:
            if file.lower().endswith('.dbf'):
                dir1_files.add(file.lower().strip())
    
    # Collect files in directory 2
    for root, _, files in os.walk(os.path.expanduser(directory2)):
        for file in files:
            if file.lower().endswith('.dbf'):
                dir2_files.add(file.lower().strip())

    # Identify files present in both directories and the DBF list
    in_both_dirs_and_csv = dir1_files.intersection(dir2_files).intersection(dbf_files_to_include)
    
    # Identify files in Directory 1 and the DBF list but not in Directory 2
    in_dir1_and_csv_only = dbf_files_to_include.intersection(dir1_files) - dir2_files
    
    # Identify files in the DBF list but missing from both directories
    missing_from_both_dirs = dbf_files_to_include - dir1_files - dir2_files

    # Output results
    print("\nFiles in both directories and DBF list:")
    for file in sorted(in_both_dirs_and_csv):
        print(file)

    print("\nFiles in Directory 1 and DBF list but not in Directory 2:")
    for file in sorted(in_dir1_and_csv_only):
        print(file)

    print("\nFiles in DBF list but missing from both directories:")
    for file in sorted(missing_from_both_dirs):
        print(file)

if __name__ == "__main__":
    # Set up argument parser
    parser = argparse.ArgumentParser(description="Compare DBF files across two directories and a CSV file.")
    parser.add_argument(
        '--directory1', 
        type=str, 
        default='~/Downloads/GC22OCT24_full', 
        help="Directory containing the full set of files (default: '~/Downloads/GC22OCT24_full')"
    )
    parser.add_argument(
        '--directory2', 
        type=str, 
        default='~/Downloads/GC22OCT24', 
        help="Directory containing the pared-down set of files (default: '~/Downloads/GC22OCT24')"
    )
    parser.add_argument(
        '--dbf_list_path', 
        type=str, 
        default='~/Downloads/DBF_List.csv', 
        help="Path to the CSV file listing DBF files to include"
    )
    
    # Parse arguments
    args = parser.parse_args()
    
    # Run the comparison function
    compare_directories(args.directory1, args.directory2, args.dbf_list_path)
