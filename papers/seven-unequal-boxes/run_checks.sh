#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/cube.txt" "$scratch/witness.txt"; rmdir "$scratch"' EXIT
for program in cube witness
do
    python3 -B "programs/$program.py" > "$scratch/$program.txt"
    diff -u "output/$program.txt" "$scratch/$program.txt"
done
echo "ALL CHECKS PASSED"
