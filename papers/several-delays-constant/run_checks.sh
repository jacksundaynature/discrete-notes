#!/usr/bin/env bash
# Runs all checks and compares with output/.  With the argument "write" it rewrites output/.
set -euo pipefail
d=$(cd "$(dirname "$0")" && pwd); cd /
t=$(mktemp -d); trap 'rm -rf "$t"' EXIT
export PYTHONDONTWRITEBYTECODE=1
python3 "$d"/programs/constants.py > "$t/constants.txt" &
python3 "$d"/programs/instability.py > "$t/instability.txt" &
python3 "$d"/programs/continuous_example.py > "$t/continuous_example.txt" &
wait
g++ -O2 -o "$t/overshoot" "$d"/programs/overshoot.cpp
for i in 0 1 2 3 4 5 6 7 8 9; do "$t/overshoot" $i > "$t/o$i" & done; wait
cat "$t"/o? > "$t/overshoot.txt"
for f in constants instability continuous_example overshoot; do
  if [ "${1:-}" = write ]; then cp "$t/$f.txt" "$d/output/$f.txt"; fi
  if diff "$t/$f.txt" "$d/output/$f.txt" > /dev/null; then echo "$f: same"; else echo "$f: DIFFERENT"; fi
done
if grep -q VIOLATION "$t/overshoot.txt"; then echo "VIOLATION"; exit 1; fi
