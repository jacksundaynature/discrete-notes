#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXX)
trap 'rm -f "$work/signs.txt" "$work/cartesian.txt"; rmdir "$work"' EXIT
for name in signs cartesian
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
