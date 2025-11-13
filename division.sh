#!/usr/bin/env bash

if [ $# -ne 2 ]; then
    echo "Error: two numbers must be provided"
fi

if ! [[ $1 =~ ^-?[0-9]+$ ]]; then
    echo "Error: both arguments must be integers"
fi

if ! [[ $2 =~ ^-?[0-9]+$ ]]; then
    echo "Error: both arguments must be integers"
fi

if [ "$2" -eq 0 ]; then
    echo "Error: division by zero is not allowed"
fi

echo "scale=0; $1 / $2" | bc
