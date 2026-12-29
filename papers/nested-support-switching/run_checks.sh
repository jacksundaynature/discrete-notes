#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -f "$work/certificate.txt" "$work/flow.txt"
      rmdir "$work"' EXIT
for name in certificate flow
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
    echo "$name matched"
done
echo "ALL CHECKS PASSED"
