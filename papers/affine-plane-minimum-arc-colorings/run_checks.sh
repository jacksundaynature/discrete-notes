#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$scratch"' EXIT
for program in incidence norm
do
    python3 -B "programs/$program.py" > "$scratch/$program.txt"
    diff -u "output/$program.txt" "$scratch/$program.txt"
done
echo "All checks passed."
