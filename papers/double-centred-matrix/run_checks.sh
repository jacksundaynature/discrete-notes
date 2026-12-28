#!/bin/sh
set -eu
case "$0" in
    */*) cd "${0%/*}" ;;
esac
shasum -a 256 -c SHA256SUMS
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/borders" "$work/equality" "$work/caps"; rmdir "$work"' EXIT
for name in borders equality caps
do
    python3 -B "programs/$name.py" > "$work/$name"
    diff -u "output/$name.txt" "$work/$name"
done
echo "ALL CHECKS PASSED"
