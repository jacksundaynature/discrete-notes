#!/bin/sh
# Repeats the runs of ../logs (C++17, Python 3 standard library). Run in this directory.
# Time on one laptop: about 6 minutes for gen (n = 12), under 2 minutes for the rest.
set -e
for p in controls one gen lemma rnd; do c++ -O3 -std=c++17 -o $p $p.cpp; done
./controls > ../logs/controls.log
./one > ../logs/one.log
./gen 12 4 > ../logs/gen12d4.log
for a in "11 5" "12 5" "12 6"; do ./lemma $a > ../logs/lemma-$(echo $a | tr ' ' -).log; done
{ ./rnd | python3 check.py; python3 -c 'e=[(i,(i+1)%14) for i in range(14)]+[(i,(i+5)%14) for i in range(0,14,2)]; print("14 2 4 "+" ".join("%d-%d"%x for x in e))' | python3 check.py; ./rnd c; } > ../logs/check.log
