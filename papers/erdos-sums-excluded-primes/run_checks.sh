#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$tmp/products.txt" "$tmp/integral.txt" && rmdir "$tmp"' EXIT
for case_name in products integral
do
    python3 -I "programs/check_$case_name.py" > "$tmp/$case_name.txt"
    diff -u "output/$case_name.txt" "$tmp/$case_name.txt"
done
echo "ALL CHECKS PASSED"
