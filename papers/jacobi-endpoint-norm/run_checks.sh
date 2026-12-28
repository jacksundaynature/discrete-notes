#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
for name in linear fourier moments
do
    python3 -I "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
