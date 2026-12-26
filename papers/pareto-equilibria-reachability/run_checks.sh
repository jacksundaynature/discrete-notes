#!/bin/bash
# Python 3, standard library only.  Exit status 0 only if every check prints the expected line.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
python3 programs/check.py > "$T/log" 2>&1
cat "$T/log"; echo ----
want "Example x, no clause (winners, paper): correct answer no, printed procedure answers yes"
want "Example x, no clause (winners, late): correct answer no, printed procedure answers yes"
want "Example x, no clause (costs, late): correct answer no"
want "Example clause x: correct answer yes, printed procedure yes, count reading no"
want "Times of Section 5 (D, B, G at 2, M_i at 2i+2, clause vertex at 2(a+b)+3, challenge clauses by 2(a+b)+2): True"
want "Reduction (winners, paper): 332 instances, 210 true: mismatches 0; printed procedure wrong on 122, count reading wrong on 162"
want "Reduction (winners, late): 332 instances, 210 true: mismatches 0; printed procedure wrong on 122, count reading wrong on 162"
want "Reduction (costs, late): 332 instances, 210 true: mismatches 0"
want "Control (costs with the clause vertex at the start): wrong on 56 of 195"
want "ALL OK"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
