#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$scratch"' EXIT
ulimit -c 0
export TMPDIR="$PWD/$scratch"
"${CXX:-c++}" -std=c++17 -O3 programs/count.cpp -o "$scratch/count"
"$scratch/count" > "$scratch/count.txt"
diff -u output/count.txt "$scratch/count.txt"
python3 programs/links.py > "$scratch/links.txt"
diff -u output/links.txt "$scratch/links.txt"
echo "All checks passed."
