#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1
then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi

work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
trap 'exit 1' HUP INT TERM
python3 programs/check.py > "$work/check.txt"
diff -u output/check.txt "$work/check.txt"
TMPDIR="$work" "${CXX:-c++}" -std=c++17 -O3 -UNDEBUG programs/graphs.cpp -o "$work/graphs"
"$work/graphs" > "$work/graphs.txt"
diff -u output/graphs.txt "$work/graphs.txt"
echo "ALL CHECKS PASSED"
