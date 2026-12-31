#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.sidon.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
export PYTHONDONTWRITEBYTECODE=1
export LC_ALL=C
"${CXX:-c++}" -O3 -std=c++17 programs/bound.cpp -o "$work/bound"
python3 programs/check.py "$work/bound" "$work" > "$work/audit.txt"
diff -u output/audit.txt "$work/audit.txt"
for n in 17 18
do
    echo "Checking order $n"
    "$work/bound" "$n" < "$work/j$n" > "$work/upper$n.txt"
    diff -u "output/upper$n.txt" "$work/upper$n.txt"
done
echo "ALL CHECKS PASSED"
