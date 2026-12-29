#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$work/exact.txt" "$work/orbit.txt" "$work/current" "$work/saved"; rmdir "$work"' EXIT
python3 -B programs/exact.py > "$work/exact.txt"
diff -u output/exact.txt "$work/exact.txt"
python3 -B programs/orbit.py > "$work/orbit.txt"
sed 's/ angle_error=.* counts=/ counts=/' output/orbit.txt > "$work/saved"
sed 's/ angle_error=.* counts=/ counts=/' "$work/orbit.txt" > "$work/current"
diff -u "$work/saved" "$work/current"
cat "$work/orbit.txt"
echo "ALL CHECKS PASSED"
