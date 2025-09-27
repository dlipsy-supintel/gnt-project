import os
import argparse
import json
import re
from sqlalchemy import create_engine, Table, MetaData, select, update, text

def parse_arguments():
    parser = argparse.ArgumentParser(description='Convert FoxPro .PRG files to Python scripts.')
    parser.add_argument('input_directory', help='Directory containing .PRG files')
    parser.add_argument('--config', required=True, help='Path to the JSON configuration file for DB credentials')
    parser.add_argument('--output', required=True, help='Directory to output the converted .py files')
    args = parser.parse_args()
    return args

def load_db_credentials(config_path):
    try:
        with open(config_path, 'r') as config_file:
            db_config = json.load(config_file)
            user = db_config['user']
            password = db_config['password']
            host = db_config['host']
            database = db_config['database']
            port = db_config.get('port', 3306)
            charset = db_config.get('charset', 'utf8mb4')
            use_unicode = db_config.get('use_unicode', True)
            # Construct the DATABASE_URL
            database_url = (
                f"mysql+pymysql://{user}:{password}@{host}:{port}/{database}"
                f"?charset={charset}&use_unicode={str(use_unicode).lower()}"
            )
            return database_url
    except FileNotFoundError:
        print(f"Configuration file not found: {config_path}")
        raise
    except KeyError as e:
        print(f"Missing database configuration key: {e}")
        raise
    except json.JSONDecodeError as e:
        print(f"Error parsing JSON configuration: {e}")
        raise

def get_prg_files(input_directory):
    return [f for f in os.listdir(input_directory) if f.lower().endswith('.prg')]

def preprocess_lines(lines):
    """
    Merges lines that are continued with a semicolon at the end.
    Returns a list of logical lines.
    """
    logical_lines = []
    current_line = ''
    for line in lines:
        # Remove comments at the end of the line
        line = re.sub(r'\s*\*\*.*', '', line)  # Remove '**' comments
        line = re.sub(r'\s*&&.*', '', line)    # Remove '&&' comments

        stripped_line = line.rstrip('\n').rstrip()
        # Handle line continuation with semicolon
        if stripped_line.endswith(';'):
            current_line += stripped_line[:-1] + ' '
        else:
            current_line += stripped_line
            if current_line.strip():  # Avoid adding empty lines
                logical_lines.append(current_line)
            current_line = ''
    if current_line.strip():
        logical_lines.append(current_line)
    return logical_lines

def parse_replace_statement(line):
    """
    Parses a FoxPro REPLACE statement and returns the update values and condition.
    """
    # Remove 'REPLACE' and 'ALL' keywords
    line = line.strip()
    line = re.sub(r'^REPLACE\s+ALL\s+', '', line, flags=re.IGNORECASE)
    line = re.sub(r'^REPLACE\s+', '', line, flags=re.IGNORECASE)

    # Split the line into assignments and optional condition
    if ' FOR ' in line.upper():
        assignments_part, condition = re.split(r'\s+FOR\s+', line, flags=re.IGNORECASE)
    else:
        assignments_part = line
        condition = None

    # Regular expression to match field WITH expression
    # Adjusted regex to allow optional whitespace after 'WITH'
    assignments = []
    buffer = ''
    paren_level = 0
    quote_char = None
    for char in assignments_part:
        if char in ('"', "'"):
            if quote_char is None:
                quote_char = char
            elif quote_char == char:
                quote_char = None
        elif char == '(' and quote_char is None:
            paren_level += 1
        elif char == ')' and quote_char is None:
            paren_level -= 1
        elif char == ',' and paren_level == 0 and quote_char is None:
            assignments.append(buffer.strip())
            buffer = ''
            continue
        buffer += char
    if buffer.strip():
        assignments.append(buffer.strip())

    update_values = {}
    for assignment in assignments:
        assignment = assignment.strip()
        # Updated regex to allow optional whitespace after 'WITH'
        match = re.match(r'(.*?)\s*WITH\s*(.*)', assignment, flags=re.IGNORECASE)
        if match:
            field = match.group(1).strip()
            expression = match.group(2).strip()
            # Replace FoxPro functions with Python equivalents if necessary
            expression = expression.replace('ALLTRIM', 'str.strip')
            expression = expression.replace('CHRTRAN', 'str.translate')
            expression = expression.replace('SUBSTR', 'str[{}:{}]')
            expression = expression.replace('STRTRAN', 'str.replace')
            expression = expression.replace('IIF', '({}) if ({}) else ({})')
            expression = expression.replace('.T.', 'True').replace('.F.', 'False')
            # Handle strings enclosed in single or double quotes
            if (expression.startswith("'") and expression.endswith("'")) or \
               (expression.startswith('"') and expression.endswith('"')):
                expression = f"{expression}"
            update_values[field] = expression
        else:
            # Ignoring unrecognized assignments in REPLACE statements
            pass
    return update_values, condition

def convert_prg_to_py(input_directory, output_directory, files_to_convert, database_url):
    """
    Convert .PRG files to Python (.py) equivalents with executable logic.
    """
    for file_name in files_to_convert:
        prg_path = os.path.join(input_directory, file_name)
        py_path = os.path.join(output_directory, os.path.splitext(file_name)[0] + ".py")
        
        if not os.path.exists(prg_path):
            # PRG file not found for conversion
            continue
        
        try:
            with open(prg_path, 'r') as prg_file:
                content = prg_file.readlines()
        except Exception as e:
            # Error reading the PRG file
            continue

        # Preprocess lines to handle line continuations
        logical_lines = preprocess_lines(content)

        converted_lines = [
            f"# Converted from {file_name}\n\n",
            "from sqlalchemy import create_engine, Table, MetaData, select, update, text\n",
            "\n",
            "# Database setup\n",
            f"DATABASE_URL = '{database_url}'\n",
            "engine = create_engine(DATABASE_URL)\n",
            "metadata = MetaData()\n\n",
            "def main():\n",
            "    # Define your tables here\n",
            "    # For example: gnt = Table('gnt', metadata, autoload_with=engine)\n",
            "    pass\n\n"
        ]
        
        indent_level = 1  # Keep track of indentation for proper code formatting
        for line in logical_lines:
            stripped = line.strip()
            upper_stripped = stripped.upper()
            indent = '    ' * indent_level

            if stripped.startswith("*") or "&&" in stripped:
                # Convert comments
                comment = stripped.lstrip('*').split('&&')[-1].strip()
                converted_lines.append(f"{indent}# {comment}\n")
            elif re.match(r'^\s*DO\s+WHILE\b', stripped, re.IGNORECASE):
                # Convert FoxPro DO WHILE to Python while loop
                condition = re.sub(r'^\s*DO\s+WHILE\s+', '', stripped, flags=re.IGNORECASE).strip()
                converted_lines.append(f"{indent}while {condition}:\n")
                indent_level += 1
            elif re.match(r'^\s*SCAN\b', stripped, re.IGNORECASE):
                # Convert FoxPro SCAN to a loop over records
                converted_lines.append(f"{indent}# SCAN loop\n")
                converted_lines.append(f"{indent}for record in records:\n")
                indent_level += 1
            elif re.match(r'^\s*SELECT\b', stripped, re.IGNORECASE):
                # Handle SELECT statements
                converted_lines.append(f"{indent}# {stripped}\n")
            elif re.match(r'^\s*REPLACE\b', stripped, re.IGNORECASE):
                # Parse the REPLACE statement
                update_values, condition = parse_replace_statement(stripped)
                if update_values:
                    converted_lines.append(f"{indent}# Update statement\n")
                    converted_lines.append(f"{indent}stmt = update(table).values({update_values})\n")
                    if condition:
                        converted_lines.append(f"{indent}stmt = stmt.where({condition})\n")
                    converted_lines.append(f"{indent}with engine.connect() as connection:\n")
                    converted_lines.append(f"{indent}    connection.execute(stmt)\n")
                else:
                    # Ignoring unrecognized REPLACE syntax
                    pass
            elif re.match(r'^\s*IF\b', stripped, re.IGNORECASE):
                # Convert FoxPro IF to Python if condition
                condition = re.sub(r'^\s*IF\s+', '', stripped, flags=re.IGNORECASE).strip()
                converted_lines.append(f"{indent}if {condition}:\n")
                indent_level += 1
            elif re.match(r'^\s*ELSE\b', stripped, re.IGNORECASE):
                # Handle ELSE
                indent_level -= 1
                indent = '    ' * indent_level
                converted_lines.append(f"{indent}else:\n")
                indent_level += 1
            elif re.match(r'^\s*ENDCASE\b|^\s*ENDIF\b|^\s*ENDDO\b|^\s*ENDSCAN\b|^\s*ENDPROC\b', stripped, re.IGNORECASE):
                # End of block
                indent_level = max(indent_level - 1, 1)
            elif re.match(r'^\s*RETURN\b', stripped, re.IGNORECASE):
                converted_lines.append(f"{indent}return\n")
            else:
                # Convert general statements
                converted_lines.append(f"{indent}# {stripped}  # Placeholder for logic\n")

        converted_lines.append("\nif __name__ == '__main__':\n")
        converted_lines.append("    main()\n")
        
        try:
            with open(py_path, 'w') as py_file:
                py_file.writelines(converted_lines)
            print(f"Converted {prg_path} to {py_path}")
        except Exception as e:
            # Error writing to the output Python file
            continue

def main():
    args = parse_arguments()
    try:
        database_url = load_db_credentials(args.config)
    except Exception as e:
        # Failed to load database credentials
        return

    if not os.path.exists(args.output):
        os.makedirs(args.output)
        # Created output directory

    files_to_convert = get_prg_files(args.input_directory)
    if not files_to_convert:
        # No .PRG files found in the input directory
        return

    convert_prg_to_py(args.input_directory, args.output, files_to_convert, database_url)

if __name__ == '__main__':
    main()
