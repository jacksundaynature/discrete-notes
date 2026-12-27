#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
work=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$work/count" "$work/count.txt" "$work/audit.txt"; rmdir "$work"' EXIT
"${CXX:-c++}" -O3 -std=c++17 programs/count.cpp -o "$work/count"
"$work/count" > "$work/count.txt"
diff -u output/count.txt "$work/count.txt"
python3 programs/audit.py "$work/count.txt" > "$work/audit.txt"
diff -u output/audit.txt "$work/audit.txt"
echo "ALL CHECKS PASSED"
