import pandas as pd
import psycopg2

# PostgreSQL connection details
DB_CONFIG = {
    'host': '153.92.214.155',
    'port': 5432,
    'dbname': 'gnt',
    'user': 'gnt',
    'password': 'wmTEVdEwg^8mL1BkP$!8Isr5kDXA$2Z2m'
}

# Load the CSV data
file_path = './uk.csv'
uk_data = pd.read_csv(file_path)

# Connect to PostgreSQL
def get_table_columns(table_name, conn):
    """Fetch columns of a table from PostgreSQL schema."""
    query = f"""
        SELECT column_name
        FROM information_schema.columns
        WHERE table_name = '{table_name}';
    """
    with conn.cursor() as cur:
        cur.execute(query)
        return [row[0] for row in cur.fetchall()]

# Validate columns
def validate_columns(row, conn):
    table_name = row['FILNAM'].strip().lower()
    columns = [col.strip() for col in row['UKCOLS'].split(',')]
    try:
        db_columns = get_table_columns(table_name, conn)
        missing_columns = [col for col in columns if col.lower() not in db_columns]
        if missing_columns:
            return f"Table '{table_name}' missing columns: {', '.join(missing_columns)}"
        return f"Table '{table_name}' validation passed."
    except Exception as e:
        return f"Error validating table '{table_name}': {e}"

# Main execution
try:
    conn = psycopg2.connect(**DB_CONFIG)
    results = uk_data.apply(lambda row: validate_columns(row, conn), axis=1)
    conn.close()

    # Save results to a file
    results.to_csv('./validation_results.csv', index=False, header=False)
    print("Validation results saved to './validation_results.csv'")
except Exception as e:
    print(f"Error during validation: {e}")

