#!/bin/bash

# Define the directory where your binary is located
BIN_DIR="$HOME/myBins"

# Ensure the directory exists
mkdir -p "$BIN_DIR"

# Add the directory to PATH if it's not already there
case ":$PATH:" in
  *":$BIN_DIR:"*) ;;  # already in PATH
  *) export PATH="$BIN_DIR:$PATH" ;;
esac
