#!/bin/bash
grep -RIl -- "password =" "$1" 2>/dev/null
