#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS > /dev/null
T=$(mktemp -d)
python3 programs/check_sets.py > "$T/sets.txt"
"${CXX:-c++}" -O3 -std=c++17 programs/checkcert.cpp -o "$T/checkcert"
("$T/checkcert" certs/king26.txt; "$T/checkcert" certs/tri27.txt) > "$T/checkcert.txt"
python3 programs/check_window.py certs/king26.txt 6 60 > "$T/king26.txt"
python3 programs/check_window.py certs/tri27.txt 10 40 > "$T/tri27.txt"
python3 programs/check_cylinder.py KING -1 1 3 22 51 7 > "$T/cylinder_king.txt"
for f in sets checkcert king26 tri27 cylinder_king; do diff -u "output/$f.txt" "$T/$f.txt"; done
echo "ALL CHECKS PASSED"
