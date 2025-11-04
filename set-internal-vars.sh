#!/bin/bash

# Define variables
MY_MESSAGE="Hello World"
MY_NUM=100
MY_PI=3.142
MY_ARR=(one two three four five)

# Print values
echo "$MY_MESSAGE"
echo "$MY_NUM"
echo "$MY_PI"

# Print array elements separated by commas
echo "${MY_ARR[*]}" | sed 's/ /, /g'

