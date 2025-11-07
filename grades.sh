#!/bin/bash

# --- Check number of arguments ---
if [ $# -ne 1 ]; then
  >&2 echo "Error: expect 1 argument only!"
  exit 1
fi

# --- Validate that the argument is a positive integer ---
if ! [[ "$1" =~ ^[0-9]+$ ]] || [ "$1" -le 0 ]; then
  >&2 echo "Error: expect 1 argument only!"
  exit 1
fi

num_students=$1

# Arrays to store names and grades
declare -a names
declare -a grades

for ((i=1; i<=num_students; i++)); do
  # Read name (allow spaces)
  read -p "Student Name #$i: " -r name
  names+=("$name")

  # Read grade (user input)
  read -p "Student Grade #$i: " -r grade_input

  # Trim whitespace from grade_input
  grade=$(echo "$grade_input" | tr -d '[:space:]')

  # Validate grade: must be an integer and 0..100
  if ! [[ "$grade" =~ ^[0-9]+$ ]] || [ "$grade" -gt 100 ]; then
    >&2 echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted."
    exit 1
  fi

  grades+=("$grade")
done

# After collecting all inputs, print evaluations in order
for ((i=0; i<num_students; i++)); do
  name="${names[i]}"
  grade="${grades[i]}"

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
