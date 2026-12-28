#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
temp=$(mktemp output/run.XXXXXXXX)
trap 'rm -f "$temp"' EXIT
for name in check chain internal
do
    python3 -B "programs/$name.py" > "$temp"
    diff -u "output/$name.txt" "$temp"
done
echo "ALL CHECKS PASSED"
