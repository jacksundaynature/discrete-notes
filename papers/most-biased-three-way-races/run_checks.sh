#!/bin/sh
set -eu
cd "$(dirname "$0")"
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./.verify.XXXXXXXX)
trap 'rm -rf "$scratch"' EXIT
for name in certify middle distinct order analytic
do
    python3 -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
echo "ALL CHECKS PASSED"
