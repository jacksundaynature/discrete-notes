#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmpdir=$(mktemp -d ./checks.XXXXXXXX)
trap 'rm -f "$tmpdir/trace.txt" "$tmpdir/bounds.txt"; rmdir "$tmpdir"' EXIT
for name in trace bounds
do
    python3 -I -B "programs/$name.py" > "$tmpdir/$name.txt"
    diff -u "output/$name.txt" "$tmpdir/$name.txt"
done
echo "ALL CHECKS PASSED"
