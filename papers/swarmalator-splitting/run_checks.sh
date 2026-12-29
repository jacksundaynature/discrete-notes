#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
work=$(mktemp -d .checks.XXXXXXXX)
trap 'rm -rf "$work"' EXIT
for name in check control sweep
do
    "${CXX:-c++}" -std=c++17 -O3 -fno-fast-math -ffp-contract=off "programs/$name.cpp" -o "$work/$name"
    "$work/$name" > "$work/$name.txt"
    diff -u "output/$name.txt" "$work/$name.txt"
done
for mode in shift omit
do
    if "$work/control" "$mode"; then
        echo "Unexpected acceptance of $mode"
        exit 1
    else
        test "$?" = 1
        echo "Rejected $mode"
    fi
done
echo "All checks passed"
