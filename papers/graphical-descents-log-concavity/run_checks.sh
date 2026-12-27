#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.check.XXXXXXXX)
trap 'rm -f "$work/check.txt" "$work/offsets.txt" && rmdir "$work"' EXIT
for program in check offsets
do
    python3 -I -B "programs/$program.py" > "$work/$program.txt"
    diff -u "output/$program.txt" "$work/$program.txt"
done
echo "All checks passed."
