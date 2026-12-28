#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
shasum -a 256 -c SHA256SUMS
for check in algebra shoot
do
    result=$(python3 -B "programs/$check.py")
    diff -u "output/$check.txt" - <<EOF
$result
EOF
    echo "$check output reproduced"
done
echo "ALL CHECKS PASSED"
