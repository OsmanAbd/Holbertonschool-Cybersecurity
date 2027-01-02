#!/bin/bash
awk -F: '$3 >= 1000 && $3 < 65534 {print $1}' "$1" | xargs -r -I {} awk -F: -v u="{}" '$1 ~ /^(disk|docker|shadow)$/ {n=split($4,m,","); for(i=1;i<=n;i++) if(m[i]==u) print u":"$1}' /etc/group
