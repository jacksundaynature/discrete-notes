#!/bin/bash
# Needs Python 3 (standard library only; set PYTHON) and a C++17 compiler (set CXX). Exit status 0 only if all checks succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
f=0
d=$(mktemp -d) || exit 1
"${CXX:-c++}" -std=c++17 -O2 -o "$d/brute" programs/brute.cpp || exit 1
b="$d/brute"
echo "== verify.py"; "${PYTHON:-python3}" programs/verify.py || f=1
echo "== all profiles"
for K in 1 2 3 4 5 6 7 8 9 10 11 12 13; do "$b" 2 3 1 $K || f=1; done
"$b" 2 4 1 5 || f=1; "$b" 2 5 1 3 || f=1; "$b" 3 4 1 3 || f=1
for r in "2 3" "3 4" "4 7" "5 9"; do "$b" 2 3 $r || f=1; done
echo "== pseudorandom profiles"
for K in 5 7 12 20 30 57 100; do
  "$b" 2 5 1 $K 100000 1 || f=1; "$b" 3 5 1 $K 40000 2 || f=1; "$b" 3 7 1 $K 4000 3 || f=1; "$b" 4 6 1 $K 4000 4 || f=1
done
"$b" 3 5 10 37 40000 5 || f=1; "$b" 2 6 100 250 50000 6 || f=1
echo "== control: the sum of utilities instead of the product must give violations"
if "$b" 2 3 1 6 sum; then echo "control failed"; f=1; fi
rm -f "$b"; rmdir "$d"
if [ $f = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $f
