#!/bin/bash
# Needs Python 3 (standard library) and g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
# Default: about half a minute on four cores (all trees up to 23 vertices). Option --full: all trees up to 26 vertices, about five minutes more.
# The line for n = 27 in output/search.txt takes longer still; run  search 27  by hand.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
cp -r programs output "$t/" && cd "$t" || exit 1
g++ -O3 -std=c++17 -pthread -o search programs/search.cpp || exit 1
last=23; [ "$1" = --full ] && last=26
f=0
cmpf() { if cmp -s "$1" "$2"; then echo "ok   $2"; else echo "FAIL $2"; f=1; fi; }
python3 programs/glued.py table >glued.txt & 
{ python3 programs/exact.py lemmas; python3 programs/exact.py structured; python3 programs/glued.py check; } >lemmas.txt &
python3 programs/exact.py census 12 >census.txt &
wait
cmpf glued.txt output/glued.txt; cmpf lemmas.txt output/lemmas.txt; cmpf census.txt output/census.txt
for n in $(seq 4 $last); do ./search $n "$(nproc)"; done >search.txt
# the number of trees listed in full depends on the order of the threads and is not compared
strip() { sed 's/listed_fully=[0-9]* //' "$1"; }
strip search.txt >a; strip output/search.txt | head -n "$(wc -l <a)" >b; mv b "output: search.txt"; cmpf a "output: search.txt"
python3 programs/exact.py winners output/search.txt >winners.txt || f=1; cmpf winners.txt output/winners.txt
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
