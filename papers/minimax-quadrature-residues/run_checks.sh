#!/bin/sh
set -eu
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
export OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1
shasum -a 256 -c SHA256SUMS
tmpdir=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$tmpdir/interpolate.txt" "$tmpdir/moments.txt"; rmdir "$tmpdir"' EXIT
for name in interpolate moments
do
    python3 -B "programs/$name.py" > "$tmpdir/$name.txt"
    diff -u "output/$name.txt" "$tmpdir/$name.txt"
done
python3 -B - <<'PY'
from pathlib import Path
assert __debug__
left = Path("output/interpolate.txt").read_text().splitlines()
right = Path("output/moments.txt").read_text().splitlines()
for n in range(12):
    assert left[n+1].split()[:4] == right[n+4].split()
assert left[-12:] == right[-12:]
assert left[15:19] == right[18:22]
print("Independent calculations agree at printed precision.")
PY
echo "ALL CHECKS PASSED"
