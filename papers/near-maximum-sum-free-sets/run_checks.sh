#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -f "$check_dir/examples.txt" "$check_dir/projection.txt" "$check_dir/offsets.txt"
      rmdir "$check_dir"' EXIT
for test in examples projection offsets
do
    python3 -B "programs/$test.py" > "$check_dir/$test.txt"
    diff -u "output/$test.txt" "$check_dir/$test.txt"
done
echo "ALL CHECKS PASSED"
