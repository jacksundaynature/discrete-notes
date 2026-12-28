#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 OMP_NUM_THREADS=1 MKL_NUM_THREADS=1
unset PYTHONOPTIMIZE
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$work/boxes.txt" "$work/scan.txt" && rmdir "$work"' EXIT
for name in boxes scan
do
    python3 -B "programs/$name.py" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
python3 -B - "$work/scan.txt" <<'PY'
import sys
from pathlib import Path
lines = Path(sys.argv[1]).read_text().splitlines()[2:]
paper = Path('paper.md').read_text().splitlines()
results = {}
top = [19999, 19999]
total = 0
for line in lines:
    k,d,m,c,n = map(int,line.split())
    assert (k,d) not in results and c == m+1 and n == top[k]-m
    results[k,d] = c
    top[k] = m
    total += n
assert len(results) == 38 and total == 39815
for d in range(2,21):
    a,b = results[0,d],results[1,d]
    assert f'| {d} | {a} | {b} | {a+1} | {b+1} |' in paper
print('All 38 cutoffs and index conversions agree with the paper.')
PY
echo "ALL CHECKS PASSED"
