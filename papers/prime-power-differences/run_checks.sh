#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$tmp/check.txt"; rmdir "$tmp"' EXIT
python3 -B programs/check.py > "$tmp/check.txt"
diff -u output/check.txt "$tmp/check.txt"
echo "ALL CHECKS PASSED"
