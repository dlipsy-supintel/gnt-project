#!/bin/bash
# Batch script to set up Python venv, install requirements, and run the migration

set -e  # Exit on error

# 1. Create virtual environment if it doesn't exist
if [ ! -d ".venv" ]; then
  echo "Creating Python virtual environment in .venv..."
  python3 -m venv .venv
fi

# 2. Activate the virtual environment
source .venv/bin/activate

echo "Virtual environment activated."

# 3. Upgrade pip
pip install --upgrade pip

# 4. Install requirements
pip install -r requirements.txt

echo "Requirements installed."

echo "To run the migration, use:"
echo "python dbf_to_sqlserver_migration.py --source /path/to/dbf_folder --config db_config_server.json" 