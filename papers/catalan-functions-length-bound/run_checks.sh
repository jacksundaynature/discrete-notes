#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1
then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
tmp=$(mktemp -d .check.XXXXXXXX)
trap 'rm -f "$tmp/pair.txt" "$tmp/cross.txt"; rmdir "$tmp"' EXIT
for name in pair cross
do
    python3 -B "programs/$name.py" > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
done
echo "All checks passed."
