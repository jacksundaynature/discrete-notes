#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/current.txt" && rmdir "$work"' EXIT
for check in certificate finite seam
do
    python3 -B "programs/$check.py" > "$work/current.txt"
    diff -u "output/$check.txt" "$work/current.txt"
    echo "$check passed"
done
echo "ALL CHECKS PASSED"
