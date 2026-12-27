#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/rankings.txt" "$scratch/positions.txt" "$scratch/constructions.txt"; rmdir "$scratch"' EXIT
for check in rankings positions constructions
do
    python3 -E -B "programs/$check.py" > "$scratch/$check.txt"
    diff -u "output/$check.txt" "$scratch/$check.txt"
done
echo "ALL CHECKS PASSED"
