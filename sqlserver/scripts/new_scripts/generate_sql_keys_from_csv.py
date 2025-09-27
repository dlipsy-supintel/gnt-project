import pandas as pd
import os
import argparse

def sanitize_identifier(name):
    # Lowercase and wrap in brackets for SQL Server
    return f'[{name.lower()}]'

def generate_constraint_sql(table, column, constraint_type, ref_table=None, ref_column=None):
    table_sql = sanitize_identifier(table)
    column_sql = sanitize_identifier(column)
    if constraint_type == 'PRIMARY KEY':
        constraint_name = f"pk_{table}_{column}".lower()
        return f"""
IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = '{constraint_name}')
BEGIN
    ALTER TABLE {table_sql} ADD CONSTRAINT [{constraint_name}] PRIMARY KEY ({column_sql});
END
GO
"""
    elif constraint_type == 'UNIQUE':
        constraint_name = f"uq_{table}_{column}".lower()
        return f"""
IF NOT EXISTS (SELECT * FROM sys.key_constraints WHERE name = '{constraint_name}')
BEGIN
    ALTER TABLE {table_sql} ADD CONSTRAINT [{constraint_name}] UNIQUE ({column_sql});
END
GO
"""
    elif constraint_type == 'FOREIGN KEY' and ref_table and ref_column:
        constraint_name = f"fk_{table}_{column}".lower()
        ref_table_sql = sanitize_identifier(ref_table)
        ref_column_sql = sanitize_identifier(ref_column)
        return f"""
IF NOT EXISTS (SELECT * FROM sys.foreign_keys WHERE name = '{constraint_name}')
BEGIN
    ALTER TABLE {table_sql} WITH NOCHECK ADD CONSTRAINT [{constraint_name}] FOREIGN KEY ({column_sql}) REFERENCES {ref_table_sql}({ref_column_sql});
END
GO
"""
    else:
        return ''

def main():
    parser = argparse.ArgumentParser(description='Generate SQL Server constraint script from keys_analysis.csv')
    parser.add_argument('--csv', default='keys_analysis.csv', help='Input CSV file (default: keys_analysis.csv)')
    parser.add_argument('--output', default='add_keys_from_csv.sql', help='Output SQL file (default: add_keys_from_csv.sql)')
    args = parser.parse_args()

    if not os.path.exists(args.csv):
        print(f"Error: {args.csv} not found.")
        return 1

    df = pd.read_csv(args.csv)
    # Only process PK, UNIQUE, and FK
    df = df[df['Constraint Type'].isin(['PRIMARY KEY', 'UNIQUE', 'FOREIGN KEY'])]

    sql_lines = [
        '-- SQL Server constraint script generated from keys_analysis.csv',
        'SET NOCOUNT ON;',
        'GO\n'
    ]

    for _, row in df.iterrows():
        table = row['Table']
        column = row['Column']
        constraint_type = row['Constraint Type']
        if constraint_type == 'FOREIGN KEY':
            ref_table = row.get('Referenced Table', None)
            ref_column = row.get('Referenced Column', None)
            sql = generate_constraint_sql(table, column, constraint_type, ref_table, ref_column)
        else:
            sql = generate_constraint_sql(table, column, constraint_type)
        if sql:
            sql_lines.append(sql)

    with open(args.output, 'w', encoding='utf-8') as f:
        f.write('\n'.join(sql_lines))
    print(f"SQL constraint script written to {args.output}")

if __name__ == '__main__':
    main() 