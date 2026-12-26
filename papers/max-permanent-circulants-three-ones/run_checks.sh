#!/bin/bash
# Python 3 (standard library only).  exit status 0 only if every program succeeds and prints the expected line.  about 10 seconds
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
unset PYTHONOPTIMIZE   # the programs use assert
T=$(mktemp) || exit 1; trap 'rm -f "$T"' EXIT; f=0
want(){ if grep -qF -- "$1" "$T"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
for p in certificates.py finite.py small.py; do echo "== $p"; python3 $p || { echo "FAILED $p"; }; done > "$T" 2>&1
cat "$T"; echo ----
grep -q "FAILED" "$T" && f=1
want "certificates ok"
want "lattices 8609, all below p_n; largest ratio 14/15"
want "control: support {0,1,2}, n=20, is above p_n"
want "groups: supports 1074 all agree with Theorem 1 and Corollary 2"
want "lattices: 97 with n<=16; permanent = half the sum of the |D|"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
