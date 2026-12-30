#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checkdir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$checkdir/check.txt" "$checkdir/witness.txt"; rmdir "$checkdir"' EXIT
for name in check witness
do
    python3 -B "programs/$name.py" > "$checkdir/$name.txt"
    diff -u "output/$name.txt" "$checkdir/$name.txt"
done
echo "ALL CHECKS PASSED"
