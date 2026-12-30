#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checkdir=$(mktemp -d ./verify.XXXXXXXX)
trap 'rm -f "$checkdir/result.txt"
rmdir "$checkdir"' EXIT
for name in extensions crosscheck check
do
    python3 -B "programs/$name.py" > "$checkdir/result.txt"
    diff -u "output/$name.txt" "$checkdir/result.txt"
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
