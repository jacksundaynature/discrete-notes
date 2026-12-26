#!/bin/sh
set -e
cd "$(dirname "$0")/programs"
python3 lemma.py 8 > ../output/lemma.out
python3 arcs.py 7 > ../output/arcs.out
python3 graphs.py > ../output/graphs.out
T=$(mktemp -d)
g++ -O2 -std=c++17 -o "$T/gen" gen.cpp
g++ -O2 -std=c++17 -o "$T/ham" ham.cpp
echo "1 0" > "$T/g1"
for k in 2 3 4 5 6 7 8 9; do "$T/gen" < "$T/g$((k-1))" > "$T/g$k"; done
: > ../output/ham.out
for k in 3 4 5 6 7 8 9; do echo "n=$k" >> ../output/ham.out; "$T/ham" < "$T/g$k" >> ../output/ham.out; done
echo "control: TAR edges only, n=5 (every graph must fail)" >> ../output/ham.out
"$T/ham" -tar < "$T/g5" | tail -1 >> ../output/ham.out
