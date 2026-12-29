#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$scratch/steps.txt" "$scratch/radial.txt"
rmdir "$scratch"' EXIT
for check in steps radial
do
    python3 -B "programs/$check.py" > "$scratch/$check.txt"
    diff -u "output/$check.txt" "$scratch/$check.txt"
    cat "$scratch/$check.txt"
done
echo "ALL CHECKS PASSED"
