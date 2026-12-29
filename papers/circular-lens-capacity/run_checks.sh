#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
result=$(mktemp ./check.XXXXXXXX)
trap 'rm -f "$result"' EXIT
export MPMATH_NOGMPY=1
python3 -B programs/check.py > "$result"
diff -u output/check.txt "$result"
echo "ALL CHECKS PASSED"
