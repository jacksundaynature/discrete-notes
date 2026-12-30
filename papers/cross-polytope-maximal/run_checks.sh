#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$scratch/check.txt" "$scratch/contour.txt" && rmdir "$scratch"' EXIT
for name in check contour
do
    python3 "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
    cat "$scratch/$name.txt"
done
echo "ALL CHECKS PASSED"
