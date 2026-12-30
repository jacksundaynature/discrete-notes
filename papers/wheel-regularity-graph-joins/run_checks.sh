#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
actual=$(mktemp output/check.XXXXXXXX)
trap 'rm -f "$actual"' EXIT
python3 -B programs/check.py > "$actual"
diff -u output/check.txt "$actual"
echo "ALL CHECKS PASSED"
