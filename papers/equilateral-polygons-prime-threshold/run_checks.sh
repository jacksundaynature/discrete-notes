#!/bin/sh
set -eu
cd "$(dirname "$0")"
if command -v sha256sum >/dev/null 2>&1; then
    sha256sum -c SHA256SUMS
else
    shasum -a 256 -c SHA256SUMS
fi
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -f "$work/polygons.txt" "$work/triangles.txt"; rmdir "$work"' EXIT
for test in polygons triangles; do
    python3 "programs/$test.py" > "$work/$test.txt"
    diff -u "output/$test.txt" "$work/$test.txt"
    cat "$work/$test.txt"
done
echo "All checks passed."
