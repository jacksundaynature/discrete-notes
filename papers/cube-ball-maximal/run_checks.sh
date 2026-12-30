#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
scratch=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$scratch/check.txt" "$scratch/crosscheck.txt"
      rmdir "$scratch"' EXIT
for name in check crosscheck; do
    python3 -IB "programs/$name.py" > "$scratch/$name.txt"
    diff -u "output/$name.txt" "$scratch/$name.txt"
done
python3 -IB - <<'PYTHON'
from pathlib import Path

primary = Path("output/check.txt").read_text().splitlines()
secondary = Path("output/crosscheck.txt").read_text().splitlines()
if primary[1:3] != secondary[:2]:
    raise SystemExit("The periodic moments disagree.")
PYTHON
echo "ALL CHECKS PASSED"
