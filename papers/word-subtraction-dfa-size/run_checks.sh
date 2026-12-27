#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in check probes
do
    actual=$(python3 -B "programs/$name.py")
    printf '%s\n' "$actual" | diff -u "output/$name.txt" -
done
echo "ALL CHECKS PASSED"
