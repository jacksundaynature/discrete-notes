#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/current.txt" && rmdir "$scratch"' EXIT
for name in edges grid verify
do
    python3 -E "programs/$name.py" > "$scratch/current.txt"
    diff -u "output/$name.txt" "$scratch/current.txt"
    echo "$name matched"
done
echo "ALL CHECKS PASSED"
