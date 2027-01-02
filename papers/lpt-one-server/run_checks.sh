#!/bin/bash
# Needs Python 3 (standard library) and g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
# Option --write replaces the files in output/.
cd "$(dirname "$0")" || exit 1
here=$PWD; export PYTHONDONTWRITEBYTECODE=1 LC_ALL=C
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT; cp -r programs output "$t/"; cd "$t" || exit 1; f=0
for p in small random family listed dump; do g++ -O2 -std=c++17 -o "$t/$p" programs/$p.cpp & done; wait
run() { "$@" || echo "FAILED: $*"; }
(run ./small 2 7 12 >s2)& (run ./small 3 5 18 >s3)& (run ./small 4 5 14 >s4)& (run ./small 5 4 24 >s5; run ./small 1 6 10 >s1)& wait
for s in 1 2 3 4 7 20; do (run ./random $s 20000 >r$s)& done; wait
i=0; for a in "2 4 7" "3 4 7" "4 3 13"; do i=$((i+1)); (run python3 programs/brute.py $a >b$i; run ./dump $a >d$i)& done; wait
cat s1 s2 s3 s4 s5 >small.txt; cat r1 r2 r3 r4 r7 r20 >random.txt; run ./family >family.txt; run ./listed >listed.txt
i=0; for a in "2 4 7" "3 4 7" "4 3 13"; do i=$((i+1)); cmp -s b$i d$i && echo "(s, N, pmax) = ($a): both programs agree on all $(wc -l <d$i) instances" || echo "FAILED: $a"; done >compare.txt
for x in small random compare family listed; do
  [ "$1" = --write ] && { cp $x.txt output/; cp $x.txt "$here/output/"; }
  if cmp -s $x.txt output/$x.txt && ! grep -q FAILED $x.txt; then echo "ok   $x.txt"; else echo "FAIL $x.txt"; f=1; fi; done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"; exit $f
