#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
export TMPDIR="$PWD/${work#./}"
trap 'rm -rf "$work"' EXIT
python3 programs/local.py > "$work/local.txt"
diff -u output/local.txt "$work/local.txt"
python3 programs/clique.py > "$work/clique.txt"
diff -u output/clique.txt "$work/clique.txt"
"${CXX:-c++}" -O3 -std=c++17 programs/test.cpp -o "$work/test"
"$work/test" > "$work/controls.txt"
diff -u output/controls.txt "$work/controls.txt"
echo "Local checks and controls passed. Full enumeration is separate."
