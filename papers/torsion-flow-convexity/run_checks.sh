#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/polynomial.txt" "$scratch/disk.txt"; rmdir "$scratch"' EXIT
for name in polynomial disk
do
    python3 "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
echo "ALL CHECKS PASSED"
