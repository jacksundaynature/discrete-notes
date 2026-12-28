#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
for name in compare modes
do
    result=$(python3 -I "programs/$name.py")
    printf '%s\n' "$result" | diff -u "output/$name.txt" -
done
echo "ALL CHECKS PASSED"
