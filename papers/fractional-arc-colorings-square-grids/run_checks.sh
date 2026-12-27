#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
work=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
python3 programs/covers.py > "$work/covers.txt"
diff -u output/covers.txt "$work/covers.txt"
"${CXX:-c++}" -O3 -std=c++17 programs/dual.cpp -o "$work/dual"
"$work/dual" > "$work/dual.txt"
diff -u output/dual.txt "$work/dual.txt"
echo "ALL CHECKS PASSED"
