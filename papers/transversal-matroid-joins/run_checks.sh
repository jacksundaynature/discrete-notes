#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$tmp/matching.txt" "$tmp/circuits.txt" && rmdir "$tmp"' EXIT
for program in matching circuits
do
    python3 -B "programs/$program.py" > "$tmp/$program.txt"
    diff -u "output/$program.txt" "$tmp/$program.txt"
done
echo "ALL CHECKS PASSED"
