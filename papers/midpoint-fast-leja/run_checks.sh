#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
python3 -B programs/prefix.py > "$work/prefix.txt"
diff -u output/prefix.txt "$work/prefix.txt"
export TMPDIR="$PWD/$work"
export CLANG_MODULE_CACHE_PATH="$TMPDIR/modules"
"${CC:-cc}" -std=c99 -O2 programs/explore.c -lm -o "$work/explore"
"$work/explore" > "$work/explore.txt"
diff -u output/explore.txt "$work/explore.txt"
echo "ALL CHECKS PASSED"
