#!/bin/sh
# usage: sh run_checks.sh [output folder]
d=$(cd "$(dirname "$0")" && pwd); o=${1:-$(mktemp -d)}; mkdir -p "$o"; ok=1
python3 "$d/programs/check_a.py" > "$o/check_a.txt" || ok=0
python3 "$d/programs/check_c.py" > "$o/check_c.txt" || ok=0
c++ -O2 -std=c++17 "$d/programs/check_b.cpp" -o "$o/check_b" && "$o/check_b" > "$o/check_b.txt" || ok=0
for f in check_a check_b check_c; do cmp "$o/$f.txt" "$d/output/$f.txt" || ok=0; done
[ $ok = 1 ] && echo "ALL OK" || { echo "FAILED"; exit 1; }
