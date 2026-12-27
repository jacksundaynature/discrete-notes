#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
python3 programs/rows.py > "$work/rows.txt"
diff -u output/rows.txt "$work/rows.txt"
"${CXX:-c++}" -O3 -std=c++17 -Wall -Wextra -pedantic programs/pairs.cpp -o "$work/pairs"
"$work/pairs" programs/blocks.txt > "$work/pairs.txt"
diff -u output/pairs.txt "$work/pairs.txt"
echo "All checks passed."
