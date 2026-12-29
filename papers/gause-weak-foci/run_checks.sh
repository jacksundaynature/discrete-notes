#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for check in jets field
do
    actual=$(python3 -B "programs/$check.py")
    expected=$(cat "output/$check.txt")
    if [ "$actual" != "$expected" ]; then
        echo "$check output mismatch" >&2
        exit 1
    fi
    echo "$check reproduced"
done
echo "ALL CHECKS PASSED"
