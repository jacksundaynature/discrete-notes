#!/bin/sh
# Reproduces output/. One process at a time, about 2.5 GB at most (check.py); most of the time is n=15.
set -e
cd "$(dirname "$0")"
B=$(mktemp -d)
for f in m3 g1 bal16; do c++ -O2 -std=c++17 programs/$f.cpp -o "$B/$f"; done
for n in 4 5 6 7 8 9 10 11 12 13 14 15; do "$B/m3" $n > output/n$n.txt 2> /dev/null; done
"$B/g1" 5 19 > output/g1.txt
"$B/bal16" > output/bal16.txt
python3 programs/check.py > output/check.txt
