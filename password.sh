#!/bin/bash

CSV_FILE="users.csv"

read -s -p "共通の初期パスワードを入力してください: " INITIAL_PASSWORD
echo

tail -n +2 "$CSV_FILE" |
while IFS= read -r username
do
    username=${username%$'\r'}

    if [[ ! "$username" =~ ^siw-[0-9]{6}$ ]]; then
        echo "Invalid username: [$username]"
        continue
    fi

    if ! id "$username" >/dev/null 2>&1; then
        echo "Skipped: $username does not exist"
        continue
    fi

    printf '%s:%s\n' "$username" "$INITIAL_PASSWORD" |
        sudo chpasswd

    sudo chage -d 0 "$username"

    echo "Password set: $username"
done

unset INITIAL_PASSWORD
