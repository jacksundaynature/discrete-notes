#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$work/rule.txt" "$work/search.txt" && rmdir "$work"' EXIT
for name in rule search
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
    echo "$name counts match"
done
echo "ALL CHECKS PASSED"
