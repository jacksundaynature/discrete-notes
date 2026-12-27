#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
export TMPDIR="$PWD/$work"
python3 programs/check.py > "$work/check.txt"
diff -u output/check.txt "$work/check.txt"
for name in rank orders
do
    "${CXX:-c++}" -std=c++17 -O3 "programs/$name.cpp" -o "$work/$name"
    nice -n 15 "$work/$name" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
