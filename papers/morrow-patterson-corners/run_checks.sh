#!/bin/sh
set -eu
if [ -d release/programs ]; then
    cd release
fi
shasum -a 256 -c SHA256SUMS
tmpdir=$(mktemp -d .verify.XXXXXXXX)
trap 'rm -f "$tmpdir"/result.txt; rmdir "$tmpdir"' EXIT
for name in boundary energy identities interpolate boxes
do
    python3 -I -B "programs/$name.py" > "$tmpdir/result.txt"
    diff -u "output/$name.txt" "$tmpdir/result.txt"
    echo "$name passed including controls"
done
echo "ALL CHECKS PASSED"
