#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
export TMPDIR="$PWD/$work"
for name in verify enumerate
do
    "${CXX:-c++}" -O3 -std=c++17 "programs/$name.cpp" -o "$work/$name"
    "$work/$name" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
    echo "$name matched"
done
python3 programs/control.py > "$work/control.txt"
diff -u output/control.txt "$work/control.txt"
echo "control matched"
echo "ALL CHECKS PASSED"
