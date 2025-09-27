import pyodbc
import os
import argparse
import time
from tqdm import tqdm

def execute_sql_file(conn, file_path):
    """Execute a SQL file and return success status."""
    try:
        with open(file_path, 'r', encoding='utf-8') as f:
            sql_content = f.read()
            
        cursor = conn.cursor()
        cursor.execute(sql_content)
        conn.commit()
        cursor.close()
        return True
    except Exception as e:
        print(f"\nError executing {file_path}: {str(e)}")
        return False

def main():
    parser = argparse.ArgumentParser(description='Execute multiple SQL files on SQL Server')
    parser.add_argument('--server', required=True, help='SQL Server name')
    parser.add_argument('--database', required=True, help='Database name')
    parser.add_argument('--username', required=True, help='SQL Server username')
    parser.add_argument('--password', required=True, help='SQL Server password')
    parser.add_argument('--start-file', type=int, default=1, help='Starting file number (default: 1)')
    parser.add_argument('--end-file', type=int, help='Ending file number (default: process all files)')
    parser.add_argument('--batch-size', type=int, default=10, help='Number of files to process before committing (default: 10)')
    args = parser.parse_args()

    # Create connection string
    conn_str = f"DRIVER={{ODBC Driver 17 for SQL Server}};SERVER={args.server};DATABASE={args.database};UID={args.username};PWD={args.password}"
    
    try:
        print("Connecting to SQL Server...")
        conn = pyodbc.connect(conn_str)
        print("Connected successfully!")
    except Exception as e:
        print(f"Error connecting to SQL Server: {str(e)}")
        return 1

    # Get list of SQL files
    sql_files = []
    file_num = args.start_file
    while True:
        file_path = f"my_tables_data{file_num}.sql"
        if not os.path.exists(file_path):
            break
        if args.end_file and file_num > args.end_file:
            break
        sql_files.append(file_path)
        file_num += 1

    if not sql_files:
        print("No SQL files found to process!")
        return 1

    print(f"\nFound {len(sql_files)} SQL files to process")
    print(f"Starting from file {args.start_file}")
    if args.end_file:
        print(f"Ending at file {args.end_file}")
    print(f"Batch size: {args.batch_size} files\n")

    # Process files in batches
    successful_files = 0
    failed_files = 0
    start_time = time.time()

    try:
        for i in tqdm(range(0, len(sql_files), args.batch_size), desc="Processing batches"):
            batch = sql_files[i:i + args.batch_size]
            batch_success = True
            
            # Process each file in the batch
            for file_path in batch:
                if execute_sql_file(conn, file_path):
                    successful_files += 1
                else:
                    failed_files += 1
                    batch_success = False
                    break  # Stop processing this batch if a file fails
            
            if not batch_success:
                print(f"\nStopping after batch {i//args.batch_size + 1} due to error")
                break

    except KeyboardInterrupt:
        print("\n\nProcess interrupted by user!")
    except Exception as e:
        print(f"\nUnexpected error: {str(e)}")
    finally:
        conn.close()
        
        # Print summary
        elapsed_time = time.time() - start_time
        print("\nExecution Summary:")
        print(f"Total files processed: {successful_files + failed_files}")
        print(f"Successful: {successful_files}")
        print(f"Failed: {failed_files}")
        print(f"Time elapsed: {elapsed_time:.2f} seconds")

if __name__ == '__main__':
    main() 