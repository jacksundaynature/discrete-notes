#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$scratch/bounds.txt" "$scratch/profiles.txt" "$scratch/modes.txt"
      rmdir "$scratch"' EXIT
for name in bounds profiles modes
do
    python3 "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
    echo "$name reproduced"
done
echo "ALL CHECKS PASSED"
