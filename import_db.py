from dbfread import DBF

dbf_file = 'test.dbf'  # Update the path if necessary

# Read the .dbf file
dbf_table = DBF(dbf_file, encoding='cp1253')  # cp1253 is the code page for Greek Windows; adjust if necessary

# Print field information
for field in dbf_table.fields:
    print(f"Field name: {field.name}, Type: {field.type}, Length: {field.length}, Decimal count: {field.decimal_count}")
