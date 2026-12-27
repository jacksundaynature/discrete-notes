#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in differences check
do
    actual=$(python3 -B "programs/$name.py")
    expected=$(cat "output/$name.txt")
    if [ "$actual" != "$expected" ]; then
        echo "Output mismatch in $name" >&2
        exit 1
    fi
    printf '%s\n' "$actual"
done
echo "ALL CHECKS PASSED"
