#!/bin/bash

# File to search
FILE="file-researcher/facts.txt"

# Complete sentence starting with "It takes 12 honey"
grep -o 'It takes 12 honey[^.]*\.' "$FILE"

# All lines where the word "year" appears, with line numbers
grep -n 'year' "$FILE"
