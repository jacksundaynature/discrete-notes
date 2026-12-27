#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
tmp=$(mktemp -d .check.XXXXXXXX)
trap 'rm -rf "$tmp"' EXIT
compare() {
    name=$1
    shift
    "$@" > "$tmp/$name.txt"
    diff -u "output/$name.txt" "$tmp/$name.txt"
}
"${CXX:-c++}" -std=c++17 -O3 programs/search.cpp -o "$tmp/search"
compare search "$tmp/search"
compare table "$tmp/search" table
compare audit python3 programs/audit.py
compare positions python3 programs/positions.py
compare certificate python3 programs/certificate.py
compare forward python3 programs/forward.py
"${CXX:-c++}" -std=c++17 -O3 programs/targets.cpp -o "$tmp/targets"
compare targets "$tmp/targets"
echo "ALL CHECKS PASSED"
