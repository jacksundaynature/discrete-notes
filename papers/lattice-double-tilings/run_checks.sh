#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -f "$scratch/constants.txt" "$scratch/geometry.txt"
      rmdir "$scratch"' EXIT
for item in constants geometry
do
    python3 "programs/check_$item.py" > "$scratch/$item.txt"
    diff -u "output/$item.txt" "$scratch/$item.txt"
done
echo "All checks passed."
