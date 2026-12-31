#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in geometry profiles
do
    result=$(python3 -B "programs/$name.py")
    printf '%s\n' "$result" | diff -u "output/$name.txt" -
done
echo "ALL CHECKS PASSED"
