#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
result=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$result"' EXIT
python3 -IB programs/check.py > "$result"
diff -u output/check.txt "$result"
echo "ALL CHECKS PASSED"
