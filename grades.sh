#!/bin/bash

# --- Validate argument count ---
if [ $# -ne 1 ]; then
  >&2 echo "Error: expect 1 argument only!"
  exit 1
fi

# --- Validate that argument is a positive integer ---
if ! [[ "$1" =~ ^[0-9]+$ ]] || [ "$1" -le 0 ]; then
  >&2 echo "Error: expect 1 argument only!"
  exit 1
fi

num_students=$1

for ((i=1; i<=num_students; i++)); do
  read -p "Student Name #$i: " name
  read -p "Student Grade #$i: " grade

  # Trim whitespace
  grade=$(echo "$grade" | tr -d '[:space:]')

  # Validate numeric and within 0–100
  if ! [[ "$grade" =~ ^[0-9]+$ ]] || [ "$grade" -gt 100 ]; then
    >&2 echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted."
    exit 1
  fi

  if [ "$grade" -ge 90 ]; then
    echo "$name: You did an excellent job!"
  elif [ "$grade" -ge 70 ]; then
    echo "$name: You did a good job!"
  elif [ "$grade" -ge 50 ]; then
    echo "$name: You need a bit more effort!"
  else
    echo "$name: You had a poor performance!"
  fi
done
