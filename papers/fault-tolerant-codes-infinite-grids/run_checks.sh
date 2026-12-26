#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS > /dev/null
T=$(mktemp -d)
python3 programs/check_grid.py > "$T/check_grid.txt"
diff -u output/check_grid.txt "$T/check_grid.txt"
python3 programs/check_exact.py > "$T/check_exact.txt"
diff -u output/check_exact.txt "$T/check_exact.txt"
echo "ALL CHECKS PASSED"
