#!/bin/bash
awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' "$1" | while read -r user; do id -nG "$user" 2>/dev/null | tr ' ' '\n' | grep -E '^(disk|docker|shadow)$' | sed "s/^/$user:/"; done
