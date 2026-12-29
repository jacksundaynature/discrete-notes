#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$work/positions.txt" "$work/check.txt"
rmdir "$work"' EXIT
for program in positions check
do
    python3 -I -B "programs/$program.py" > "$work/$program.txt"
    diff -u "output/$program.txt" "$work/$program.txt"
done
echo "ALL CHECKS PASSED"
