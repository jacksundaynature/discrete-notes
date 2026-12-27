#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
python3 programs/check.py > "$tmp/check.txt"
diff -u output/check.txt "$tmp/check.txt"
"${CXX:-c++}" -O3 -std=c++17 programs/census.cpp -o "$tmp/census"
"$tmp/census" > "$tmp/census.txt"
diff -u output/census.txt "$tmp/census.txt"
echo 'ALL CHECKS PASSED'
