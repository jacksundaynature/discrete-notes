#!/bin/sh
set -eu
case $0 in
  */*) cd "${0%/*}" ;;
esac
export LC_ALL=C
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$tmp/direct.txt" "$tmp/analytic.txt"; rmdir "$tmp"' EXIT
for name in direct analytic
do
    python3 -B "programs/$name.py" > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
done
echo "ALL CHECKS PASSED"
