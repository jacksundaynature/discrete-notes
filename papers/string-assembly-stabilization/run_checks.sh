#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
work="$PWD/$work"
trap 'rm -rf "$work"' EXIT
export TMPDIR="$work"
${CXX:-c++} -O3 -std=c++17 programs/orbits.cpp -o "$work/orbits"
"$work/orbits" > "$work/search.txt" 2> "$work/counts.txt"
diff -q output/search.txt "$work/search.txt"
diff -q output/counts.txt "$work/counts.txt"
cd "$work"
python3 ../programs/check.py search.txt > summary.txt
diff -q ../output/summary.txt summary.txt
diff -q ../output/grid.tsv grid.tsv
echo "ALL CHECKS PASSED"
