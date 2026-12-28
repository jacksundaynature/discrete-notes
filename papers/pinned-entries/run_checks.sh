#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./verify.XXXXXXXX)
trap 'rm -f "$work/test" "$work/result"; rmdir "$work"' EXIT
for name in six seven groups
do
    "${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra "programs/$name.cpp" -o "$work/test"
    "$work/test" > "$work/result"
    diff -u "output/$name.txt" "$work/result"
done
python3 -B programs/controls.py > "$work/result"
diff -u output/controls.txt "$work/result"
echo 'All checks passed.'
