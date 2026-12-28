#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
actual=$(python3 -B programs/check.py)
diff -u output/check.txt - <<END_OUTPUT
$actual
END_OUTPUT
echo "All checks passed."
