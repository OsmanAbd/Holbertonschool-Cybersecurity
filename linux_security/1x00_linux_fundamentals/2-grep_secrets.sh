#!/bin/bash
grep -R -l "password =" "$1" 2>/dev/null
