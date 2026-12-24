#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler (CXX, default c++).  exit status 0 only if all checks pass.  about 90 seconds
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/exact" "$T/brute"; rmdir "$T"' EXIT
C=${CXX:-c++}
"$C" -O3 -std=c++17 -o "$T/exact" programs/exact.cpp && "$C" -O3 -std=c++17 -o "$T/brute" programs/brute.cpp &&
python3 programs/ident.py 3000 && python3 programs/small.py && python3 programs/check.py && python3 programs/construct.py 5 2 &&
python3 programs/minima.py "$T/exact" "$T/brute" && python3 programs/necessary.py && python3 programs/absorb.py &&
python3 programs/red.py 6 24 24 && python3 programs/red.py 6 9 60 && python3 programs/red.py 25 45 6 &&
python3 programs/below.py "$T/exact" &&
[ "$(tail -1 output/second.out)" = "problems 0" ] && echo "ALL CHECKS PASSED"
