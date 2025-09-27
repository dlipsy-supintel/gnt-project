import re

input_file = "02_add_constraints_part01.sql"
output_file = "02_add_constraints_part01_notnull.sql"

with open(input_file, "r", encoding="utf-8") as f:
    sql = f.read()

# Regex to match the IF COLUMNPROPERTY block and extract the ALTER TABLE statement
pattern = re.compile(
    r"IF COLUMNPROPERTY\(OBJECT_ID\('([^']+)'\), '([^']+)', 'AllowsNull'\) = 1\s*BEGIN\s*ALTER TABLE \[\1\] ALTER COLUMN \[\2\] ([^\n;]+) NOT NULL;\s*END",
    re.MULTILINE
)

# Replace each match with just the ALTER TABLE ... NOT NULL statement
def replacer(match):
    table = match.group(1)
    column = match.group(2)
    datatype = match.group(3)
    return f"ALTER TABLE [{table}] ALTER COLUMN [{column}] {datatype} NOT NULL;"

new_sql = pattern.sub(replacer, sql)

with open(output_file, "w", encoding="utf-8") as f:
    f.write(new_sql)

print(f"Done! Output written to {output_file}")