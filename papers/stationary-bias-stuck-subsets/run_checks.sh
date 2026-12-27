#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$work/census" "$work/census.txt" "$work/family.txt" "$work/words.txt"; rmdir "$work"' EXIT
"${CXX:-c++}" -std=c++17 -O2 programs/check.cpp -o "$work/census"
"$work/census" > "$work/census.txt"
diff -u output/census.txt "$work/census.txt"
python3 programs/words.py > "$work/words.txt"
diff -u output/words.txt "$work/words.txt"
python3 programs/family.py > "$work/family.txt"
diff -u output/family.txt "$work/family.txt"
echo "All checks passed."
