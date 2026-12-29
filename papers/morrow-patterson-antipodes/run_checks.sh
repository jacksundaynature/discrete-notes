#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$work/exact.txt" "$work/grid.txt"; rmdir "$work"' EXIT
for name in exact grid
do
    python3 "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
