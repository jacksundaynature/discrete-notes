#!/bin/bash
# Python 3, standard library only; a few seconds. exit status 0 only if every check prints the expected line.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/log" "$T/a.cnf" "$T/bad.lrat"; rmdir "$T"' EXIT
f=0; want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
{ python3 -I programs/verify.py && python3 -I programs/lower.py && python3 -I programs/cayley25.py && python3 -I programs/check_lrat.py certificate/g25.cnf certificate/g25.lrat; } > "$T/log" 2>&1 || f=1
cat "$T/log"; echo ----
want "A n 25 edges 75 degrees [6] eccentricities G [2] complement [2]"
want "  gamma(G) = 6 > 5 = ceil(sqrt(25)): True"
want "C25 connection sets 4096 diameter 2: 3481 gamma>5: 0 gamma=5: 45"
want "C5xC5 connection sets 4096 diameter 2: 3616 gamma>5: 0 gamma=5: 135"
want "VERIFIED: empty clause derived, 1016 steps"
for n in 5 6 7 8 9 10 11 12 13 14 15 17 18 19 20; do if grep -q "^n $n .*more than k: \[\]$" "$T/log"; then echo "ok   n=$n"; else echo "FAIL n=$n"; f=1; fi; done
if grep -q "^n 16 .*more than k: \[(5, 5, \[10, 6, 3, 1, 0\])\]$" "$T/log"; then echo "ok   n=16, only (5,5)"; else echo "FAIL n=16"; f=1; fi
python3 -I programs/make_cnf.py "$T/a.cnf"; if cmp -s "$T/a.cnf" certificate/g25.cnf; then echo "ok   cnf file"; else echo "FAIL cnf file"; f=1; fi
awk 'NF>2 && $2!="d"{c++; if(c==500) next} {print}' certificate/g25.lrat > "$T/bad.lrat"
if python3 -I programs/check_lrat.py certificate/g25.cnf "$T/bad.lrat" >/dev/null 2>&1; then echo "FAIL control"; f=1; else echo "ok   control: certificate without its 500th step is rejected"; fi
[ $f = 0 ] && echo "ALL CHECKS PASSED"; exit $f
