#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
sample=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$sample"' EXIT
python3 -B programs/check.py > "$sample"
diff -u output/check.txt "$sample"
echo "ALL CHECKS PASSED"
