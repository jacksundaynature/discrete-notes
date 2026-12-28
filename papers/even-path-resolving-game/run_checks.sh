#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/path.txt" "$scratch/products.txt"
      rmdir "$scratch"' EXIT
for name in path products
do
    python3 -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
echo "All checks passed."
