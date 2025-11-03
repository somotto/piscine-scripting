#!/bin/bash
ls -ltu --group-directories-first --indicator-style=slash --ignore=".*" | tr '\n' ',' | sed 's/,$/\n/'
