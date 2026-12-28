#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
scratch=$(mktemp -d ./.checks.XXXXXX)
trap 'rm -rf "$scratch"' EXIT
trap 'exit 1' HUP INT TERM
export TMPDIR="$PWD/$scratch"
export CLANG_MODULE_CACHE_PATH="$TMPDIR/clang"
"${CXX:-c++}" -O2 -std=c++17 -Wall -Wextra programs/census.cpp -o "$scratch/census"
"$scratch/census" > "$scratch/census.txt"
diff -u output/census.txt "$scratch/census.txt"
python3 -B programs/audit.py > "$scratch/audit.txt"
diff -u output/audit.txt "$scratch/audit.txt"
echo "ALL CHECKS PASSED"
