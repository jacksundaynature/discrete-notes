#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -rf "$scratch"' EXIT
for name in endpoints equality
do
    python3 -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
    echo "$name passed"
done
for fault in rank distance
do
    status=0
    python3 -B programs/endpoints.py "$fault" > "$scratch/$fault.txt" || status=$?
    test "$status" -eq 1
    diff -u "output/$fault.txt" "$scratch/$fault.txt"
    echo "$fault control rejected as expected"
done
echo "ALL CHECKS PASSED"
