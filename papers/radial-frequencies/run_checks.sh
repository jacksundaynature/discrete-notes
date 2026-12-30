#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tempdir=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$tempdir"/constants.txt "$tempdir"/shells.txt "$tempdir"/kernels.txt; rmdir "$tempdir"' EXIT
for test_name in constants kernels shells
do
    python3 -B "programs/$test_name.py" > "$tempdir/$test_name.txt"
    diff -u "output/$test_name.txt" "$tempdir/$test_name.txt"
done
echo "ALL CHECKS PASSED"
