#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1; then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
unset PYTHONOPTIMIZE
actual=$(python3 -B programs/check.py)
printf '%s\n' "$actual" | diff -u output/check.txt -
echo "All checks passed."
