#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checkfile=$(mktemp ./comparison.XXXXXXXX)
trap 'rm -f "$checkfile"' EXIT
for name in gaps walk
do
    python3 "programs/$name.py" > "$checkfile"
    diff -u "output/$name.txt" "$checkfile"
done
echo "ALL CHECKS PASSED"
