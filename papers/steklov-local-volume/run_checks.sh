#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
actual=$(python3 -B programs/check.py)
printf '%s\n' "$actual" | diff -u output/check.txt -
echo "ALL CHECKS PASSED"
