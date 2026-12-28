#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$work/columns" "$work/sieve" "$work/examples"; rmdir "$work"' EXIT
python3 -B programs/columns.py > "$work/columns"
diff -u output/counts.txt "$work/columns"
python3 -B programs/sieve.py > "$work/sieve"
diff -u output/counts.txt "$work/sieve"
python3 -B programs/examples.py > "$work/examples"
diff -u output/examples.txt "$work/examples"
echo 'ALL CHECKS PASSED'
