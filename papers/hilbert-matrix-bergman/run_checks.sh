#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
result=$(mktemp .check.XXXXXXXX)
trap 'rm -f "$result"' EXIT
for name in rows strip controls
do
    python3 -E -B "programs/$name.py" > "$result"
    diff -u "output/$name.txt" "$result"
done
echo 'ALL CHECKS PASSED'
