#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
"${CXX:-c++}" -std=c++17 -O3 programs/cuts.cpp -o "$work/cuts"
if "$work/cuts" --tighten > "$work/control.txt" 2>&1; then
    echo "Tightened bound unexpectedly passed"
    exit 1
fi
grep -Fx 'invalid certificate or uncovered case at n=3' "$work/control.txt"
python3 -I programs/direct.py > "$work/direct.txt"
diff -u output/direct.txt "$work/direct.txt"
"$work/cuts" > "$work/cuts.txt"
diff -u output/cuts.txt "$work/cuts.txt"
echo "All checks passed"
