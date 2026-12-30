#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch"/moves.txt "$scratch"/limits.txt "$scratch"/vertex.txt; rmdir "$scratch"' EXIT
for check in moves limits vertex
do
    python3 -B "programs/$check.py" > "$scratch/$check.txt"
    diff -u "output/$check.txt" "$scratch/$check.txt"
done
echo "All three outputs reproduced."
