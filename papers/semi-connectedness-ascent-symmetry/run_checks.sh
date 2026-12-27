#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$scratch/check.txt" "$scratch/subsets.txt"; rmdir "$scratch"' EXIT
for name in check subsets
do
    python3 -B "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
python3 -B - "$scratch" <<'PY'
import sys
from pathlib import Path

def fingerprints(name):
    lines = (Path(sys.argv[1]) / (name+'.txt')).read_text().splitlines()
    return [line for line in lines if len(line)==64 and all(c in '0123456789abcdef' for c in line)]

a,b = fingerprints('check'), fingerprints('subsets')
if len(a)!=10 or a!=b:
    raise SystemExit('Vector cross-check failed')
print('All ten coefficient streams agree. All checks passed.')
PY
