#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
unset PYTHONOPTIMIZE
checks=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$checks/bounds.txt" "$checks/geometry.txt"; rmdir "$checks"' EXIT
python3 programs/bounds.py > "$checks/bounds.txt"
diff -u output/bounds.txt "$checks/bounds.txt"
python3 programs/geometry.py > "$checks/geometry.txt"
diff -u output/geometry.txt "$checks/geometry.txt"
echo "ALL CHECKS PASSED"
