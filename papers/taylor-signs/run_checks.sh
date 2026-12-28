#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./rerun.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
for name in separation coefficients
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
    cat "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
