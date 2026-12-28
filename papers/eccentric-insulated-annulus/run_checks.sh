#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 MKL_NUM_THREADS=1
if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
for name in geometry spectrum; do
    tmp=$(mktemp "output/$name.XXXXXXXX")
    trap 'rm -f "$tmp"' EXIT
    python3 -W error "programs/$name.py" > "$tmp"
    diff -u "output/$name.txt" "$tmp"
    rm -f "$tmp"
    trap - EXIT
done
echo "ALL CHECKS PASSED"
