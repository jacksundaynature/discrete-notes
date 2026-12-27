#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXX)
trap 'rm -f "$work/cover.txt" "$work/direct.txt"; rmdir "$work"' EXIT
python3 -B programs/cover.py > "$work/cover.txt"
diff -u output/cover.txt "$work/cover.txt"
python3 -B programs/direct.py > "$work/direct.txt"
diff -u output/direct.txt "$work/direct.txt"
echo 'ALL CHECKS PASSED'
