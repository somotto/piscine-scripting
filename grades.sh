#!/usr/bin/env bash

# Check if exactly one argument is provided
if [[ $# -ne 1 ]]; then
  echo "Error: expect 1 argument only!" >&2
  exit 1
fi

# Validate that the argument is a positive integer (number of students)
if ! [[ "$1" =~ ^[0-9]+$ ]] || [[ "$1" -eq 0 ]]; then
  echo "Error: The number of students must be a positive integer." >&2
  exit 1
fi

num_students=$1

# Loop through each student
for (( i=1; i<=num_students; i++ )); do
  # Prompt for student name
  read -p "Student Name #$i: " name

  # Prompt for student grade
  read -p "Student Grade #$i: " grade

  # Validate grade: numeric and between 0 and 100
  if ! [[ "$grade" =~ ^[0-9]+$ ]] || [[ "$grade" -gt 100 ]]; then
    echo "Error: The grade '$grade' is not a valid input. Only numerical grades between 0 and 100 are accepted." >&2
    exit 1
  fi

  # Determine the message based on the grade
  if [[ "$grade" -ge 90 ]]; then
    echo "$name: You did an excellent job!"
  elif [[ "$grade" -ge 70 ]]; then
    echo "$name: You did a good job!"
  elif [[ "$grade" -ge 50 ]]; then
    echo "$name: You need a bit more effort!"
  else
    echo "$name: You had a poor performance!"
  fi
done