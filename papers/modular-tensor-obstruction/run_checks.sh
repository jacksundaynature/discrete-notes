#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$scratch/flats.txt" "$scratch/tensor.txt"; rmdir "$scratch"' EXIT
for test in flats tensor
do
    nice -n 15 python3 "programs/$test.py" > "$scratch/$test.txt"
    diff -u "output/$test.txt" "$scratch/$test.txt"
    echo "$test matched"
done
echo "ALL CHECKS PASSED"
