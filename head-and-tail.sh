#!/bin/bash

content=$(curl -s https://learn.zone01kisumu.ke/assets/devops-branch/HeadTail.txt)
echo "$content" | head -1
echo "$content" | tail -1
