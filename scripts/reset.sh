#!/bin/bash

set -euo pipefail

DATABASE="college_internship_tracker"

echo "College Internship Application Tracker"
echo "---------------------------------------"
echo "WARNING: This will permanently delete the database:"
echo "$DATABASE"
echo

read -r -p "Type '$DATABASE' to confirm deletion: " CONFIRMATION

if [[ "$CONFIRMATION" != "$DATABASE" ]]; then
    echo "Confirmation did not match. Nothing was deleted."
    exit 1
fi

if ! command -v mysql >/dev/null 2>&1; then
    echo "Error: MySQL is not installed."
    exit 1
fi

if ! sudo systemctl is-active --quiet mysql; then
    echo "Error: MySQL is not running."
    exit 1
fi

sudo mysql -e "DROP DATABASE IF EXISTS \`$DATABASE\`;"

echo "Database '$DATABASE' has been deleted."
echo "You can now run scripts/setup.sh to rebuild it."
