#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$work/shoot.txt" "$work/threshold.txt"; rmdir "$work"' EXIT
for check in threshold shoot
do
    python3 -B "programs/$check.py" > "$work/$check.txt"
    diff -u "output/$check.txt" "$work/$check.txt"
done
echo "ALL CHECKS PASSED"
