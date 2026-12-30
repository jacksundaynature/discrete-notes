#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
for name in check bundles rectangles
do
    result=$(python3 -B "programs/$name.py")
    diff -u "output/$name.txt" - <<EOF
$result
EOF
done
echo "ALL CHECKS PASSED"
