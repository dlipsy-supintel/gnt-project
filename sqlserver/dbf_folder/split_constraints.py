import os
import math

input_file = "02_add_constraints.sql"
output_prefix = "02_add_constraints_part"
output_dir = "."

# Count total lines
with open(input_file, "r", encoding="utf-8") as f:
    lines = f.readlines()

total_lines = len(lines)
num_parts = 20
lines_per_part = math.ceil(total_lines / num_parts)

for part_num in range(num_parts):
    start = part_num * lines_per_part
    end = min(start + lines_per_part, total_lines)
    if start >= total_lines:
        break
    output_file = os.path.join(
        output_dir, f"{output_prefix}{part_num+1:02d}.sql"
    )
    with open(output_file, "w", encoding="utf-8") as outfile:
        outfile.writelines(lines[start:end])

print(f"Splitting complete. Created up to {num_parts} files, each with ~{lines_per_part} lines.")