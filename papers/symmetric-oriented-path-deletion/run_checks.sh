#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXX)
trap 'rm -rf "$work"' EXIT
"${CXX:-c++}" -std=c++17 -O3 programs/check.cpp -o "$work/check"
"$work/check" > "$work/scan.txt"
diff -u output/scan.txt "$work/scan.txt"
python3 programs/root.py > "$work/root.txt"
diff -u output/root.txt "$work/root.txt"
echo "ALL CHECKS PASSED"
