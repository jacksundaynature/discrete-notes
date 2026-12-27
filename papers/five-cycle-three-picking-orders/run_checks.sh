#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checkdir=$(mktemp -d ./.verify.XXXXXXXX)
trap 'rm -rf "$checkdir"' EXIT
unset PYTHONOPTIMIZE
for name in audit replay
do
    python3 -B "programs/$name.py" > "$checkdir/$name.txt"
    diff -u "output/$name.txt" "$checkdir/$name.txt"
    echo "$name output matches"
done
echo "All checks passed"
