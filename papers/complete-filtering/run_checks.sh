#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/games.txt" "$scratch/conditional.txt" "$scratch/figure.txt"
      rmdir "$scratch"' EXIT
for name in games conditional figure
do
    python3 -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
echo "ALL CHECKS PASSED"
