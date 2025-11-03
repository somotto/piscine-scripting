#!/bin/bash
ls -tu --ignore=".*" --indicator-style=slash | tr '\n' ',' | sed 's/,$/\n/'
