#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$tmp"' EXIT
for name in small rational intervals bridge bands controls
do
    python3 -B "programs/$name.py" > "$tmp"
    diff -u "output/$name.txt" "$tmp"
done
echo "ALL CHECKS PASSED"
