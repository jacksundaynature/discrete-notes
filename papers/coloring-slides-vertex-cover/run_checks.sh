#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
for name in distances phases family meeting
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
