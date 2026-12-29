#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tempdir=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$tempdir/averages.txt" "$tempdir/response.txt" "$tempdir/controls.txt"; rmdir "$tempdir"' EXIT
unset PYTHONOPTIMIZE
for name in averages response controls
do
    python3 -B "programs/$name.py" > "$tempdir/$name.txt"
    diff -u "output/$name.txt" "$tempdir/$name.txt"
done
echo "ALL CHECKS PASSED"
