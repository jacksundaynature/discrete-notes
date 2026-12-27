#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$check_dir/splits.txt" "$check_dir/trees.txt"; rmdir "$check_dir"' EXIT
trap 'exit 1' HUP INT TERM
for method in splits trees
do
    python3 -IB "programs/$method.py" > "$check_dir/$method.txt"
    diff -u "output/$method.txt" "$check_dir/$method.txt"
done
echo "ALL CHECKS PASSED"
