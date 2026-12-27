#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/words.txt" "$work/count.txt" "$work/family.txt" "$work/radicals.txt"; rmdir "$work"' EXIT
for name in words count family radicals
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
