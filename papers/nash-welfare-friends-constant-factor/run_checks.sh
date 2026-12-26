#!/bin/sh
# usage: sh run_checks.sh [output folder]
d=$(cd "$(dirname "$0")" && pwd); o=${1:-$(mktemp -d)}; mkdir -p "$o"
python3 "$d/programs/verify.py" > "$o/verify.txt" && cmp "$o/verify.txt" "$d/output/verify.txt" && echo "ALL OK" || { echo "FAILED"; exit 1; }
