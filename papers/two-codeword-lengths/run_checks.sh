#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
check_dir=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$check_dir"' EXIT
trap 'exit 1' HUP INT TERM
export TMPDIR="$check_dir"
"${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra programs/trees.cpp -o "$check_dir/trees"
"$check_dir/trees" > "$check_dir/trees.txt"
diff -u output/trees.txt "$check_dir/trees.txt"
for name in blocks ages
do
    python3 -B "programs/$name.py" > "$check_dir/$name.txt"
    diff -u "output/$name.txt" "$check_dir/$name.txt"
done
echo "ALL CHECKS PASSED"
