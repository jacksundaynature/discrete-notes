#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
actual=$(python3 -B programs/check.py)
expected=$(cat output/check.txt)
if [ "$actual" != "$expected" ]; then
    echo "Output mismatch" >&2
    exit 1
fi
echo "$actual"
echo "ALL CHECKS PASSED"
