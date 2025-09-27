import argparse
from dbfread import DBF

# Set up argument parser
parser = argparse.ArgumentParser(description="Read a .dbf file and print its records.")
parser.add_argument("dbf_file", type=str, help="Path to the .dbf file")

# Parse arguments
args = parser.parse_args()

# Read the .dbf file
dbf_table = DBF(args.dbf_file, encoding='cp1253')  # Adjust encoding if necessary

# Print each record
for record in dbf_table:
    print(record)
