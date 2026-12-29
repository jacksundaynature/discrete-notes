#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$check_dir/collision.txt" "$check_dir/disks.txt"; rmdir "$check_dir"' EXIT
for name in collision disks
do
    python3 "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
