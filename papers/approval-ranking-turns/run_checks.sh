#!/bin/sh
# usage: sh run_checks.sh [output folder]
d=$(cd "$(dirname "$0")" && pwd); o=${1:-$(mktemp -d)}; mkdir -p "$o"
python3 "$d/programs/check_turns.py" > "$o/check_turns.txt" && cmp "$o/check_turns.txt" "$d/output/check_turns.txt" && echo "ALL OK" || { echo "FAILED"; exit 1; }
