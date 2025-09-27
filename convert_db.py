from dbfread import DBF
import mysql.connector
import os
import json
import argparse

def map_field_type(field):
    field_type = field.type
    length = field.length
    decimal_count = field.decimal_count

    if field_type == 'C':  # Character
        return f"VARCHAR({length})"
    elif field_type == 'N':  # Numeric
        if decimal_count == 0:
            return "INT"
        else:
            return f"DECIMAL({length},{decimal_count})"
    elif field_type == 'F':  # Float
        return "FLOAT"
    elif field_type == 'D':  # Date
        return "DATE"
    elif field_type == 'T':  # DATETIME
        return "DATETIME"
    elif field_type == 'L':  # Logical
        return "TINYINT(1)"
    elif field_type == 'M':  # Memo
        return "TEXT"
    elif field_type in ('B', 'G', 'P'):  # Binary, General, Picture
        return "BLOB"
    else:
        return "VARCHAR(255)"  # Default type

def create_table(db_config, create_table_sql):
    try:
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor()
        cursor.execute(create_table_sql)
        conn.commit()
        cursor.close()
        conn.close()
        print("Table created successfully.")
    except mysql.connector.Error as err:
        print(f"Error: {err}")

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
        mysql_type = map_field_type(field)
        fields_sql.append(f"`{field_name}` {mysql_type}")
    fields_sql_str = ',\n    '.join(fields_sql)
    create_table_sql = f"""
    CREATE TABLE IF NOT EXISTS `{table_name}` (
    {fields_sql_str}
    ) CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
    """
    return create_table_sql

def insert_records(db_config, dbf_table, table_name):
    try:
        conn = mysql.connector.connect(**db_config)
        cursor = conn.cursor()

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

        placeholders = ', '.join(['%s'] * len(field_mappings))
        columns = ', '.join([f"`{adjusted_field_name}`" for _, adjusted_field_name in field_mappings])
        insert_sql = f"INSERT INTO `{table_name}` ({columns}) VALUES ({placeholders})"

        for record in dbf_table:
            values = []
            for original_field_name, _ in field_mappings:
                value = record.get(original_field_name, None)
                values.append(value)
            cursor.execute(insert_sql, values)

        conn.commit()
        cursor.close()
        conn.close()
        print("Data inserted successfully.")
    except mysql.connector.Error as err:
        print(f"Error: {err}")

if __name__ == "__main__":
    import argparse

    # Set up command-line argument parsing
    parser = argparse.ArgumentParser(description='Convert DBF files to MySQL tables.')
    parser.add_argument('dbf_folder', help='Path to the folder containing DBF files')
    args = parser.parse_args()

    dbf_folder = args.dbf_folder

    # Load DB config from JSON file
    with open('db_config.json', 'r') as f:
        db_config = json.load(f)

    # Verify if the folder exists
    if not os.path.isdir(dbf_folder):
        print(f"The folder {dbf_folder} does not exist.")
        exit(1)

    # List all .dbf files in the folder
    dbf_files = [f for f in os.listdir(dbf_folder) if f.lower().endswith('.dbf')]

    if not dbf_files:
        print(f"No .dbf files found in the folder {dbf_folder}.")
        exit(1)

    for dbf_file in dbf_files:
        full_path = os.path.join(dbf_folder, dbf_file)
        table_name = os.path.splitext(dbf_file)[0]  # Use file name without extension as table name

        print(f"\nProcessing {dbf_file}...")

        # Read the .dbf file
        dbf_table = DBF(full_path, encoding='cp1253')  # Adjust encoding if necessary

        # Generate and execute the CREATE TABLE statement
        create_table_sql = generate_create_table_sql(dbf_table, table_name)
        create_table(db_config, create_table_sql)

        # Insert records into the MySQL table
        insert_records(db_config, dbf_table, table_name)
