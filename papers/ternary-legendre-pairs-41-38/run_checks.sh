#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$tmp"' EXIT
python3 -B programs/check.py > "$tmp"
diff -u output/check.txt "$tmp"
echo 'Short checks passed. See README.md for the separate exhaustive run.'
