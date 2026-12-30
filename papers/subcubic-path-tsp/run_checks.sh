#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$tmp/results.txt" "$tmp/controls.txt" && rmdir "$tmp"' EXIT
python3 -B programs/controls.py > "$tmp/controls.txt"
diff -u output/controls.txt "$tmp/controls.txt"
python3 -B programs/check.py > "$tmp/results.txt"
diff -u output/results.txt "$tmp/results.txt"
echo "ALL CHECKS PASSED"
