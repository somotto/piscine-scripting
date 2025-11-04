#!/bin/bash

# Create and export environment variables
export MY_MESSAGE="Hello World"
export MY_NUM=100
export MY_PI=3.142

# Print only the environment variables you created
printenv | grep -E '^MY_(MESSAGE|NUM|PI)='
