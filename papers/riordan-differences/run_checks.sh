#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$check_dir/diagonals.txt" "$check_dir/walks.txt"
      rmdir "$check_dir"' EXIT
for name in diagonals walks
do
    python3 -E -B "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
done
echo "ALL CHECKS PASSED"
