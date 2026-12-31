#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$scratch"' EXIT
for test in axiom extract
do
    PYTHONOPTIMIZE=0 python3 -B "programs/$test.py" > "$scratch/$test.txt"
    diff -u "output/$test.txt" "$scratch/$test.txt"
done
echo "All checks passed."
