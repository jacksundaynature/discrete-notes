#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checkdir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$checkdir/result.txt"; rmdir "$checkdir"' EXIT
for test in quadratic moments powers
do
    python3 -B -E "programs/$test.py" > "$checkdir/result.txt"
    diff -u "output/$test.txt" "$checkdir/result.txt"
    echo "$test passed"
done
echo "All checks passed."
