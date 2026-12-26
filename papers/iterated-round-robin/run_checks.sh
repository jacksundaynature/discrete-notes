#!/bin/sh
# usage: sh run_checks.sh [output folder]
d=$(cd "$(dirname "$0")" && pwd); o=${1:-$(mktemp -d)}; mkdir -p "$o"; ok=1
: > "$o/check_proof.txt"
for q in "2" "3" "4" "5 20000" "6 6000" "7 3000" "9 800" "12 200"; do
  python3 "$d/programs/check_proof.py" $q >> "$o/check_proof.txt" || ok=0
done
python3 "$d/programs/check_cycles.py" > "$o/check_cycles.txt" || ok=0
python3 "$d/programs/check_words.py" > "$o/check_words.txt" || ok=0
for f in check_proof check_cycles check_words; do cmp "$o/$f.txt" "$d/output/$f.txt" || ok=0; done
[ $ok = 1 ] && echo "ALL OK" || { echo "FAILED"; exit 1; }
