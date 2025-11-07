#!/bin/bash

# --- Error handling: wrong number of arguments ---
if [ $# -ne 2 ]; then
  >&2 echo "Error: expect 2 arguments"
  exit 1
fi

flag=$1
username=$2

# --- Check flag validity ---
if [ "$flag" != "-e" ] && [ "$flag" != "-i" ]; then
  >&2 echo "Error: unknown flag"
  exit 1
fi

# --- Use getent to check if user exists ---
user_info=$(getent passwd "$username")

# --- Behavior for -e flag ---
if [ "$flag" = "-e" ]; then
  if [ -n "$user_info" ]; then
    echo "yes"
  else
    echo "no"
  fi
  exit 0
fi

# --- Behavior for -i flag ---
if [ "$flag" = "-i" ]; then
  if [ -n "$user_info" ]; then
    echo "$user_info"
  fi
  exit 0
fi
