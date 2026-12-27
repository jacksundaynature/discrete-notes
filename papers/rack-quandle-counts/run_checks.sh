#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -rf "$check_dir"' EXIT
unset PYTHONOPTIMIZE
for name in formulas actions
do
    python3 -B "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
done
echo "ALL CHECKS PASSED"
