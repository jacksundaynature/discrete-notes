#!/bin/sh
set -eu
cd "$(dirname "$0")"
export LC_ALL=C
shasum -a 256 -c SHA256SUMS
work=check-$$
mkdir "$work"
trap 'rm -rf "./$work"' EXIT
export TMPDIR="$PWD/$work"
${CXX:-c++} -std=c++17 -O3 -fno-fast-math -ffp-contract=off programs/cover.cpp -o "$work/cover"
for type in A B C
do
    "$work/cover" "$type" > "$work/$type.txt"
    cmp "$work/$type.txt" "output/$type.txt"
    echo "$type cover reproduced"
done
python3 -EB programs/isolate.py A B C > "$work/roots.txt"
cmp output/roots.txt "$work/roots.txt"
python3 -EB programs/tests.py > "$work/controls.txt"
cmp output/controls.txt "$work/controls.txt"
echo "Exact checks and controls passed"
