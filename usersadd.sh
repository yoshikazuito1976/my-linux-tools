#!/bin/bash

CSV_FILE="users.csv"

tail -n +2 "$CSV_FILE" |
while IFS=, read -r username
do
    if [[ ! "$username" =~ ^siw-[0-9]{6}$ ]]; then
        echo "Invalid username: $username"
        continue
    fi

    if id "$username" >/dev/null 2>&1; then
        echo "Skipped: $username already exists"
        continue
    fi

    if sudo useradd -m -s /bin/bash "$username"; then
        echo "Created: $username"
    else
        echo "Failed: $username" >&2
    fi
done
