#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checks_dir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -f "$checks_dir/finite.txt" "$checks_dir/radial.txt"; rmdir "$checks_dir"' EXIT
for name in finite radial
do
    python3 -I -B "programs/$name.py" > "$checks_dir/$name.txt"
    diff -u "output/$name.txt" "$checks_dir/$name.txt"
done
echo "ALL CHECKS PASSED"
