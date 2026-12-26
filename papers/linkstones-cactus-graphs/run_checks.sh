#!/bin/sh
# usage: sh run_checks.sh [output folder]
d=$(cd "$(dirname "$0")" && pwd); o=${1:-$(mktemp -d)}; mkdir -p "$o"
python3 "$d/programs/check_linkstones.py" > "$o/check_linkstones.txt" && cmp "$o/check_linkstones.txt" "$d/output/check_linkstones.txt" && echo "ALL OK" || { echo "FAILED"; exit 1; }
