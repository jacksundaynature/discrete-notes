#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.rerun.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
if command -v brew >/dev/null 2>&1; then
    prefix=$(brew --prefix gmp)
    set -- "-I$prefix/include" "-L$prefix/lib"
else
    set --
fi
export TMPDIR="$PWD/$work"
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C
"${CXX:-c++}" -O3 -std=c++17 "$@" programs/search.cpp -lgmpxx -lgmp -o "$work/search"
"$work/search" 30000 > "$work/table.txt" 2> "$work/scan.log"
cat "$work/scan.log"
grep -Fxq '18829 winning row count 1' "$work/scan.log"
cmp output/table.txt "$work/table.txt"
"$work/search" 41 41 2 > "$work/cap2.txt"
"$work/search" 2554 2552 14 > "$work/cap14.txt"
"$work/search" 18829 18829 41 > "$work/cap41.txt"
python3 programs/check.py "$work/table.txt" > "$work/summary.txt"
python3 programs/local.py > "$work/local.txt"
python3 programs/witness.py "$work/table.txt" "$work"/cap*.txt > "$work/witness.txt"
for name in cap2 cap14 cap41 summary local witness; do
    diff -u "output/$name.txt" "$work/$name.txt"
done
echo "ALL CHECKS PASSED"
