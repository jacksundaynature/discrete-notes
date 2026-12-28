#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONHASHSEED=0
unset PYTHONOPTIMIZE
work=$(mktemp -d ./verify.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
shasum -a 256 -c SHA256SUMS
python3 programs/controls.py > "$work/controls.txt"
"${CXX:-c++}" -std=c++17 -O3 programs/small.cpp -o "$work/small"
"$work/small" > "$work/small.txt"
python3 programs/nine.py "$work/holes" > "$work/nine.txt"
"${CXX:-c++}" -std=c++17 -O3 programs/pairs.cpp -o "$work/pairs"
"$work/pairs" < "$work/holes" > "$work/pairs.txt"
for name in controls small nine pairs; do
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "All checks passed."
