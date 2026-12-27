#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
python3 -B programs/tree.py "$work/states.txt" > "$work/tree.txt"
diff -u output/tree.txt "$work/tree.txt"
python3 -B programs/odds.py "$work/states.txt" > "$work/odds.txt"
diff -u output/odds.txt "$work/odds.txt"
echo "ALL CHECKS PASSED"
