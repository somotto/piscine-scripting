#!/usr/bin/env bash

# Check if exactly two arguments are provided
if [ $# -ne 2 ]; then
    echo "Error: two numbers must be provided"
    exit 1
fi

# Check if both arguments are integers
if ! [[ $1 =~ ^-?[0-9]+$ ]]; then
    echo "Error: both arguments must be integers"
    exit 1
fi

if ! [[ $2 =~ ^-?[0-9]+$ ]]; then
    echo "Error: both arguments must be integers"
    exit 1
fi

# Check if divisor is zero
if [ "$2" -eq 0 ]; then
    echo "Error: division by zero is not allowed"
    exit 1
fi

# Perform integer division using bc
echo "scale=0; $1 / $2" | bc
