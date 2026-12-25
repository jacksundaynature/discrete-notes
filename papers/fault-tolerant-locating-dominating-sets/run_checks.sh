#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler (CXX, default c++).  exit status 0 only if every check prints the expected line.  about 30 seconds
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/brute" "$T/brute.txt" "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
"${CXX:-c++}" -O2 -std=c++17 -o "$T/brute" programs/brute.cpp || exit 1
for p in "3 4" "3 6" "3 8" "3 10" "4 5" "4 6" "4 7" "4 8" "4 9" "5 6" "5 8" "6 7" "6 8" "6 9"; do "$T/brute" $p; done > "$T/brute.txt"
{ cat "$T/brute.txt"; python3 programs/brutecmp.py "$T/brute.txt"; python3 programs/known_values.py; python3 programs/saved.py
  python3 programs/construct.py 3 7 6; python3 programs/construct.py 3 6 2 7; } > "$T/log" 2>&1
cat "$T/log"; echo ----
want "exhaustive: values 42 below the bound 0 equal 10 [('RED', 3, 6), ('ERR', 3, 6), ('RED', 3, 8), ('DET', 3, 8), ('RED', 3, 10), ('DET', 3, 10), ('ERR', 3, 10), ('RED', 4, 8), ('RED', 4, 9), ('ERR', 4, 9)]"
want "Petersen [6, 6, 9] C8 [6, 7, 8]"
want "saved sets: cases 183 bad 0 still valid with one detector less 0"
want "d 3 - 7 from n = 6.0 (d+2)^2 : cases 168 (exceptional 12 ) failed {} ; still valid with one detector less 0"
want "d 3 - 6 from n = 2.0 (d+2)^2 to 7 (d+2)^2 : cases 2058 (exceptional 147 ) failed {} ; still valid with one detector less 0"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
