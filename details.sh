#!/bin/bash

# Target file
FILE="file1.txt"

# Ensure the file exists
if [ ! -f "$FILE" ]; then
  echo "Error: $FILE not found!"
  exit 1
fi

truncate -s 1000 "$FILE"

chmod 600 "$FILE"

touch -d "2022-01-01 00:00:00" "$FILE"
