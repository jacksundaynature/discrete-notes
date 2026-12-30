#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/parents.txt" "$work/bijection.txt"; rmdir "$work"' EXIT
for check in parents bijection
do
    python3 -B "programs/$check.py" > "$work/$check.txt"
    diff -u "output/$check.txt" "$work/$check.txt"
done
echo "ALL CHECKS PASSED"
