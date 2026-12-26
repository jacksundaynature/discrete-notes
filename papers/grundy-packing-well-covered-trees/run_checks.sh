#!/bin/bash
# Needs Python 3 (standard library only; set PYTHON) and a C++17 compiler (set CXX). Exit status 0 only if all checks succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
f=0
d=$(mktemp -d) || exit 1
"${CXX:-c++}" -std=c++17 -O2 -o "$d/graphs" programs/graphs.cpp || exit 1
echo "== verify.py 7 18"; "${PYTHON:-python3}" programs/verify.py 7 18 || f=1
echo "== radius.py 5 20000"; "${PYTHON:-python3}" programs/radius.py 5 20000 || f=1
echo "== cycles.py"; "${PYTHON:-python3}" programs/cycles.py || f=1
echo "== orders.py"; "${PYTHON:-python3}" programs/orders.py || f=1
echo "== graphs"
for n in 1 2 3 4 5 6 7; do "$d/graphs" $n || f=1; done
for n in 2 3 4 5 6 7; do "$d/graphs" $n own || f=1; done
rm -f "$d/graphs"; rmdir "$d"
if [ $f = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $f
