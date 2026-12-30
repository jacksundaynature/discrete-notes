#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$work/intervals.txt" "$work/smoothing.txt" "$work/endpoints.txt"
      rmdir "$work"' EXIT
for name in intervals smoothing endpoints
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
