#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/${work#./}"
python3 programs/controls.py > "$work/controls.txt"
diff -u output/controls.txt "$work/controls.txt"
for name in blocks symmetry
do
    "${CXX:-c++}" -std=c++17 -O3 "programs/$name.cpp" -o "$work/$name"
    "$work/$name" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
