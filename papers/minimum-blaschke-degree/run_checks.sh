#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./verify.XXXXXXXX)
trap 'rm -f "$work/check.txt"; rmdir "$work"' EXIT
python3 -I programs/check.py > "$work/check.txt"
diff -u output/check.txt "$work/check.txt"
echo "ALL CHECKS PASSED"
