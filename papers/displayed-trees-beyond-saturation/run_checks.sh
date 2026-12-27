#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
base=$PWD
tmp=$(mktemp -d "$base/.checks.XXXXXXXX")
trap 'rm -rf "$tmp"' EXIT
cd "$tmp"
export TMPDIR="$tmp"
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE
python3 "$base/programs/witness.py" > witness.txt
python3 "$base/programs/hosts.py" > hosts.txt
python3 "$base/programs/extremes.py" > extremes.txt
python3 "$base/programs/templates.py" > templates.txt
"${CXX:-c++}" -std=c++17 -O3 "$base/programs/pairs.cpp" -o pairs
./pairs > pairs.txt
for name in witness hosts extremes templates pairs
do
    diff -u "$base/output/$name.txt" "$name.txt"
done
echo 'ALL CHECKS PASSED'
