#!/bin/bash
# Needs a C++17 compiler (CXX, default c++) and Python 3.9+ (PYTHON, default python3). Exit status 0 only if both programs succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
B=$(mktemp) || exit 1
f=0
"${CXX:-c++}" -O2 -std=c++17 -o "$B" programs/check.cpp && "$B" || f=1
"${PYTHON:-python3}" programs/check.py || f=1
rm -f "$B"
if [ $f = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $f
