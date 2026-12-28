#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
checkfile=$(mktemp .check.XXXXXXXX)
trap 'rm -f "$checkfile"' EXIT
for program in identities orientations
do
    python3 -B "programs/$program.py" > "$checkfile"
    diff -u "output/$program.txt" "$checkfile"
done
echo "ALL CHECKS PASSED"
