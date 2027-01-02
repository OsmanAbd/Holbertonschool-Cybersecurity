#!/bin/bash
awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' "$1" | while read -r user; do awk -F: -v u="$user" '$1 ~ /^(disk|docker|shadow)$/ {n=split($4,m,","); for(i=1;i<=n;i++) if(m[i]==u) print u":"$1}' /etc/group; done
