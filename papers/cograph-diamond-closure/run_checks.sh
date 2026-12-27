#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
export TMPDIR="$PWD/$work"
"${CXX:-c++}" -O2 -std=c++17 programs/edges.cpp -o "$work/edges"
"$work/edges" > "$work/edges.txt"
diff -u output/edges.txt "$work/edges.txt"
python3 -B programs/labeled.py > "$work/labeled.txt"
diff -u output/labeled.txt "$work/labeled.txt"
echo "All checks passed."
