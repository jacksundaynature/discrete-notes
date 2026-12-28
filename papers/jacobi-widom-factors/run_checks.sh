#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$tmp/arc.txt" "$tmp/controls.txt"; rmdir "$tmp"' EXIT
for name in arc controls
do
    python3 -B "programs/$name.py" > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
    cat "$tmp/$name.txt"
done
echo "ALL CHECKS PASSED"
