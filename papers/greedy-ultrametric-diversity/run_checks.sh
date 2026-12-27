#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$check_dir/network.txt" "$check_dir/columns.txt"; rmdir "$check_dir"' EXIT
for name in network columns
do
    python3 -B "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
    echo "$name checks passed"
done
echo "ALL CHECKS PASSED"
