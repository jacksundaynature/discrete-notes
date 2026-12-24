#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler (CXX, default c++).  exit status 0 only if every check prints the expected line.  about 15 seconds
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/brute" "$T/brute.txt" "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
"${CXX:-c++}" -O2 -std=c++17 -o "$T/brute" programs/brute.cpp || exit 1
for p in "3 4" "3 6" "3 8" "3 10" "4 5" "4 6" "4 7" "4 8" "4 9" "4 10" "5 6" "5 8" "5 10" "6 7" "6 8" "6 9" "6 10" "7 8" "7 10"; do "$T/brute" $p; done > "$T/brute.txt"
{ python3 programs/brutecmp.py "$T/brute.txt"; python3 programs/codes.py; python3 programs/check.py formula 90; python3 programs/check.py finite
  python3 programs/check.py graphs 7 44 1; python3 programs/small.py 200; python3 programs/largecase.py 22; python3 programs/cor.py; } > "$T/log" 2>&1
cat "$T/log"; echo ----
want "exhaustive: values 38 different 0"
want "saved codes: 1261 bad 0 missing 0 extra 0 still a code without the last detector 0"
want "formula: cases 5590 different 0"
want "finite: cases 1146 largest n 96 level cap matters 0 not covered 1 [('ID', 'dense', 3, 8, 4)]"
want "BAD ID 4 8 4 True"
want "graphs: cases 1102 bad 1 still a code with one detector less 0"
want "small complement degree: cases 586 bad 0"
want "ID d=4 n=8 explicit code with 4 detectors valid: True  control, 3 detectors: False"
want "parity exceptions (d,n,s,true): [(5, 10, 3, 4), (17, 36, 5, 6), (19, 36, 5, 6), (65, 134, 7, 8), (67, 134, 7, 8), (69, 134, 7, 8)]"
want "large case: cases 7099 (I 2409 , II 4690 ) bad 0 []"
want "corollary 2: cases 2550 different 0"
want "lemma 3: cases 6266 violations 0"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
