#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$scratch/count.txt" "$scratch/check.txt" && rmdir "$scratch"' EXIT
for name in count check
do
    python3 -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
echo "ALL CHECKS PASSED"
