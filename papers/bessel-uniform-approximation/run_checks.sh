#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$work/bounds.txt" "$work/projections.txt"; rmdir "$work"' EXIT
for name in bounds projections
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
