#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
checks_dir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$checks_dir"' EXIT
trap 'exit 1' HUP INT TERM
for test_name in exact sampling
do
    python3 -B "programs/$test_name.py" > "$checks_dir/$test_name.txt"
    diff -u "output/$test_name.txt" "$checks_dir/$test_name.txt"
done
echo "All checks passed."
