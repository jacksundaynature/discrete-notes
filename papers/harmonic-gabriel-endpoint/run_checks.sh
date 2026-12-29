#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$scratch/check.txt" "$scratch/exact.txt"; rmdir "$scratch"' EXIT
for test in check exact
do
    python3 -B "programs/$test.py" > "$scratch/$test.txt"
    diff -u "output/$test.txt" "$scratch/$test.txt"
    echo "$test passed"
done
echo "ALL CHECKS PASSED"
