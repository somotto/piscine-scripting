#!/bin/bash

# List files with custom time style and extract required columns
ls -l --time-style=+"%F %R" | sed 1d | awk '{print $1, $6, $7, $8}'
