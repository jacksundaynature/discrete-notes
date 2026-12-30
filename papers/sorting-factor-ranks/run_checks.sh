#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$scratch/current.txt"; rmdir "$scratch"' EXIT
for check in ranks images small
do
    python3 -B "programs/$check.py" > "$scratch/current.txt"
    diff -u "output/$check.txt" "$scratch/current.txt"
done
echo "All checks passed."
