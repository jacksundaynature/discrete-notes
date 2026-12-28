#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$scratch/rows.txt" "$scratch/sieve.txt"; rmdir "$scratch"' EXIT
for test in rows sieve
do
    python3 -B "programs/$test.py" > "$scratch/$test.txt"
    diff -u "output/$test.txt" "$scratch/$test.txt"
done
echo "ALL CHECKS PASSED"
