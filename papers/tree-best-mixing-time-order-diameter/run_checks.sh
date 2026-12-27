#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checkdir=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$checkdir"' EXIT
unset PYTHONOPTIMIZE
for test in trees small arms templates
do
    python3 -B "programs/$test.py" > "$checkdir/$test.txt"
    diff -u "output/$test.txt" "$checkdir/$test.txt"
    echo "$test passed"
done
echo "ALL CHECKS PASSED"
