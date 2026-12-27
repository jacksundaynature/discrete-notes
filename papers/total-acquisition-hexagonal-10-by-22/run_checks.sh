#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
python3 programs/replay.py > "$work/replay.txt"
diff -u output/replay.txt "$work/replay.txt"
python3 programs/replay.py controls > "$work/inputs.txt"
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra programs/exclude.cpp -o "$work/exclude"
"$work/exclude" controls < "$work/inputs.txt" > "$work/controls.txt"
diff -u output/controls.txt "$work/controls.txt"
"$work/exclude" > "$work/search.txt"
diff -u output/search.txt "$work/search.txt"
echo "All checks passed"
