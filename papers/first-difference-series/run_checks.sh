#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./.checks.XXXXXXXX)
trap 'rm -f "$scratch/expand.txt" "$scratch/bounds.txt"
      rmdir "$scratch"' EXIT
python3 programs/expand.py > "$scratch/expand.txt"
diff -u output/expand.txt "$scratch/expand.txt"
python3 programs/bounds.py > "$scratch/bounds.txt"
diff -u output/bounds.txt "$scratch/bounds.txt"
echo 'ALL CHECKS PASSED'
