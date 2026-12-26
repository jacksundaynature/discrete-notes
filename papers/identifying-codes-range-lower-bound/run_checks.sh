#!/bin/bash
# usage: run_checks.sh [full]   default: windows for 6<=d<=25 (about a minute); full: 6<=d<=58 / 56 (about an hour)
cd "$(dirname "$0")/src" || exit 1
T=$(mktemp -d) || exit 1; f=0; export PYTHONDONTWRITEBYTECODE=1
c++ -O2 -std=c++17 -o "$T/sys" sys.cpp && c++ -O2 -std=c++17 -o "$T/sys3" sys3.cpp || exit 1
A=26; B=26; [ "$1" = full ] && { A=59; B=57; }
python3 window.py "$T/sys" ERR 6 $A 99999 > "$T/win_ERR.txt" || f=1
python3 window.py "$T/sys" DET 6 $B 99999 > "$T/win_DET.txt" || f=1
python3 exc.py "$T/sys3" ERR 6,7,8,9,10,11,12,13,16,17,18,23 5000 > "$T/exc_ERR.txt" || f=1
python3 exc.py "$T/sys3" DET 7,9,13 5000 > "$T/exc_DET.txt" || f=1
python3 n0.py "$T" || f=1
[ $f = 0 ] && echo "ALL CHECKS PASSED"; exit $f
