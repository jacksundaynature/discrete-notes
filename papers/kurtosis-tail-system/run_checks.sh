#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/check.txt" "$work/raw.txt"; rmdir "$work"' EXIT
for test in check raw
do
    python3 -B "programs/$test.py" > "$work/$test.txt"
    diff -u "output/$test.txt" "$work/$test.txt"
done
echo "ALL CHECKS PASSED"
