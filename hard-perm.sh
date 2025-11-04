#!/bin/bash

# Move into the hard-perm directory
cd hard-perm || { echo "Directory 'hard-perm' not found!"; exit 1; }

# Apply correct permissions
chmod 501 0   # dr-------x
chmod 604 1   # -r------w-
chmod 642 2   # -rw----r--
chmod 777 3   # drwxrwxrwx
chmod 551 4   # -r-x--x---
chmod 640 5   # -r--rw----
chmod 640 6   # -r--rw----
chmod 551 7   # -r-x--x---
chmod 642 8   # -rw----r--
chmod 604 9   # -r------w-
chmod 501 A   # dr-------x
