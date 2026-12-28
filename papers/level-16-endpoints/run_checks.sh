#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$check_dir/paths.txt" "$check_dir/moments.txt"; rmdir "$check_dir"' EXIT
for name in paths moments
do
    python3 "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
done
echo "ALL CHECKS PASSED"
