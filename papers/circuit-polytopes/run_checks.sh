#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./verify.XXXXXXXX)
trap 'rm -f "$check_dir/cuts.txt" "$check_dir/bounds.txt"; rmdir "$check_dir"' EXIT
for name in cuts bounds
do
    python3 -B "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
done
echo "ALL CHECKS PASSED"
