#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf -- "$work"' EXIT
export TMPDIR="$PWD/$work"
c++ -std=c++17 -O2 -Wall -Wextra -pedantic programs/check.cpp -o "$work/game"
"$work/game" > "$work/check.txt"
diff -u output/check.txt "$work/check.txt"
cat "$work/check.txt"
