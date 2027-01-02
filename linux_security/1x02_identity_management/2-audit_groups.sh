#!/bin/bash
awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' "$1" | while read -r user; do id -nG "$user" 2>/dev/null | tr ' ' '\n' | awk -v u="$user" '/^(disk|docker|shadow)$/ {print u":"$1}'; done
