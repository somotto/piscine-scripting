#!/bin/bash

# Move into the hard-perm directory
cd hard-perm || { echo "Directory 'hard-perm' not found!"; exit 1; }

# Apply correct permissions
chmod 501 0   # dr-------x
chmod 402 1   # -r------w-
chmod 604 2   # -rw----r--
chmod 777 3   # drwxrwxrwx
chmod 510 4   # -r-x--x---
chmod 460 5   # -r--rw----
chmod 460 6   # -r--rw----
chmod 510 7   # -r-x--x---
chmod 604 8   # -rw----r--
chmod 402 9   # -r------w-
chmod 501 A   # dr-------x
