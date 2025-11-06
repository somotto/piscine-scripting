#!/bin/bash

# Check number of arguments
if [ $# -ne 2 ]; then
  echo "Error: two numbers must be provided."
  exit 1
fi

num1=$1
num2=$2

# Check if both arguments are integers
if ! [[ "$num1" =~ ^-?[0-9]+$ && "$num2" =~ ^-?[0-9]+$ ]]; then
  echo "Error: both arguments must be integers."
  exit 1
fi

# Check division by zero
if [ "$num2" -eq 0 ]; then
  echo "Error: division by zero is not allowed."
  exit 1
fi

# Perform integer division (bc handles large numbers)
result=$(echo "$num1 / $num2" | bc)

echo "$result"
