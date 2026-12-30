#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v shasum >/dev/null 2>&1
then
    shasum -a 256 -c SHA256SUMS
else
    sha256sum -c SHA256SUMS
fi
checkdir=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$checkdir"' EXIT
for name in layers shells
do
    python3 -B "programs/$name.py" > "$checkdir/$name.txt"
    diff -u "output/$name.txt" "$checkdir/$name.txt"
    echo "$name passed"
done
echo "ALL CHECKS PASSED"
