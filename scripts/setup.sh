#!/bin/bash

set -euo pipefail

# Find the project directory
PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
SQL_DIR="$PROJECT_DIR/sql"

DATABASE="college_internship_tracker"

echo "College Internship Application Tracker"
echo "---------------------------------------"

# Check whether MySQL is installed
if ! command -v mysql >/dev/null 2>&1; then
    echo "Error: MySQL is not installed."
    echo "Please install MySQL Server before continuing."
    exit 1
fi

# Check whether MySQL is running
if ! sudo systemctl is-active --quiet mysql; then
    echo "Error: MySQL is not running."
    echo "Start MySQL with: sudo systemctl start mysql"
    exit 1
fi

# Check MySQL administrator access
if ! sudo mysql -e "SELECT 1;" >/dev/null 2>&1; then
    echo "Error: Unable to access MySQL using sudo."
    exit 1
fi

# Prevent accidental installation over an existing database
EXISTING_DATABASE=$(sudo mysql -Nse \
    "SELECT SCHEMA_NAME FROM INFORMATION_SCHEMA.SCHEMATA WHERE SCHEMA_NAME='$DATABASE';")

if [[ -n "$EXISTING_DATABASE" ]]; then
    echo "Error: The database '$DATABASE' already exists."
    echo "Use the reset script only if you intend to delete and rebuild it."
    exit 1
fi

# Check that all required SQL files exist
REQUIRED_SQL_FILES=(
    "01_create_database.sql"
    "02_create_tables.sql"
    "03_constraints.sql"
    "04_seed_data.sql"
    "06_views.sql"
    "07_indexes.sql"
    "08_security.sql"
)

for FILE in "${REQUIRED_SQL_FILES[@]}"; do
    if [[ ! -f "$SQL_DIR/$FILE" ]]; then
        echo "Error: Required SQL file is missing: $FILE"
        exit 1
    fi
done

# Run SQL files in installation order
SQL_FILES=(
    "01_create_database.sql"
    "02_create_tables.sql"
    "03_constraints.sql"
    "04_seed_data.sql"
    "06_views.sql"
    "07_indexes.sql"
    "08_security.sql"
)

for FILE in "${SQL_FILES[@]}"; do
    echo "Running $FILE..."
    sudo mysql < "$SQL_DIR/$FILE"
done

echo "---------------------------------------"
echo "Database setup completed successfully!"
echo "Database: $DATABASE"
