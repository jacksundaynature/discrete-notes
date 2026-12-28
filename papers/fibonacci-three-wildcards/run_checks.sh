#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d ./.check.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
export TMPDIR="$PWD/$work"
python3 programs/controls.py > "$work/controls.txt"
diff -u output/controls.txt "$work/controls.txt"
"${CXX:-c++}" -std=c++17 -O3 programs/search.cpp -o "$work/search"
if "$work/search" 6 > "$work/reject-six.txt"; then
    echo "false upper bound survived" >&2
    exit 1
else
    test "$?" -eq 1
fi
diff -u output/reject-six.txt "$work/reject-six.txt"
"$work/search" > "$work/search.txt"
diff -u output/search.txt "$work/search.txt"
echo "ALL CHECKS PASSED"
