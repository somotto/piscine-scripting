#!/bin/bash

# Print the value of PWD
printenv PWD

# Print all environment variable names that contain 'H' (without values)
printenv | grep "H" | awk -F= '{print $1}'
