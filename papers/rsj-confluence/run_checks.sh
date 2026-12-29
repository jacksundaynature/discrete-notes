#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$tmp"' EXIT
python3 -B programs/check.py > "$tmp"
diff -u output/check.txt "$tmp"
echo 'ALL CHECKS PASSED'
