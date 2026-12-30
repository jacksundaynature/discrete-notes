#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
checkdir=$(mktemp -d ./.check.XXXXXX)
trap 'rm -rf "$checkdir"' EXIT
for name in finite pairings phase
do
    python3 -B "programs/$name.py" > "$checkdir/$name.txt"
    diff -u "output/$name.txt" "$checkdir/$name.txt"
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
