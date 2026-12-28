#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
TMPDIR="$tmp" c++ -O3 -std=c++17 programs/ranks.cpp -o "$tmp/ranks"
"$tmp/ranks" > "$tmp/actual"
diff -u output/ranks.txt "$tmp/actual"
python3 programs/layers.py > "$tmp/layers"
diff -u output/layers.txt "$tmp/layers"
for fault in cycle remove extend; do
    if "$tmp/ranks" "$fault" > "$tmp/bad"; then
        echo "Unexpected success for $fault"
        exit 1
    fi
    grep -Fx "rejected $fault" "$tmp/bad"
done
echo "All checks passed."
