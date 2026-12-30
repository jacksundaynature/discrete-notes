#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS >/dev/null
tmp=$(mktemp -d ./check.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
export TMPDIR="$PWD/$tmp"
export LC_ALL=C
ln -s ../certs "$tmp/certs"
for name in verify alternate; do
    "${CXX:-c++}" -std=c++17 -O3 -Wall -Wextra "programs/$name.cpp" -o "$tmp/$name"
    (cd "$tmp" && "./$name") > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
done
for name in audit period; do
    (cd "$tmp" && python3 "../programs/$name.py") > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
done
echo 'All checks passed.'
