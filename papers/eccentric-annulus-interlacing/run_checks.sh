#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./check.XXXXXX)
trap 'rm -rf "$scratch"' EXIT
for name in brackets modes
do
    python3 "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
echo "All checks passed."
