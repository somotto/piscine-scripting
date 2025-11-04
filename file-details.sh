#!/bin/bash

# Go to the hard-perm directory
cd hard-perm || { echo "Directory 'hard-perm' not found!"; exit 1; }

# List files with custom time style and extract required columns
ls -l --time-style=+"%F %R" | sed 1d | awk '{print $1, $6, $7, $8}'
