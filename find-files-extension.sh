#!/bin/bash

find . -type f -regex '.*\.txt$' | rev | cut -d '/' -f 1 | rev | cut -d '.' -f 1
