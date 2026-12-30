#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/bounds.txt" "$work/examples.txt"
rmdir "$work"' EXIT
for test in bounds examples
do
    python3 -B "programs/$test.py" > "$work/$test.txt"
    diff -u "output/$test.txt" "$work/$test.txt"
done
echo "ALL CHECKS PASSED"
