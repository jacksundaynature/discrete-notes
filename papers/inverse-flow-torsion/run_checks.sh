#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d .checks.XXXXXX)
trap 'rm -f "$tmp/bounds.txt" "$tmp/ovals.txt"; rmdir "$tmp"' EXIT
for name in bounds ovals
do
    python3 -B "programs/$name.py" > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
done
echo 'ALL CHECKS PASSED'
