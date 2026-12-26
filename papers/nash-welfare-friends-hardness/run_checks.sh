#!/bin/sh
# usage: sh run_checks.sh [output folder]
d=$(cd "$(dirname "$0")" && pwd); o=${1:-$(mktemp -d)}; mkdir -p "$o"
python3 "$d/programs/check_reduction.py" > "$o/check_reduction.txt" && cmp "$o/check_reduction.txt" "$d/output/check_reduction.txt" && echo "ALL OK" || { echo "FAILED"; exit 1; }
