#!/bin/bash
# Python 3 (standard library only).  exit status 0 only if every check succeeds.  about 10 seconds, one thread
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
unset PYTHONOPTIMIZE   # the program uses assert
T=$(mktemp) || exit 1; trap 'rm -f "$T"' EXIT; f=0
want(){ if grep -qF -- "$1" "$T"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
python3 check.py > "$T" 2>&1 || f=1
cat "$T"; echo ----
want "ok; smallest product P_A*P_B: 2.488"
want "b=2 h=2 n=10: 52 trees (some twice), 1 with value > mu-1e-7 (the Bethe tree)"
want "b=3 h=2 n=17: 24894 trees (some twice), 1 with value > mu-1e-7 (the Bethe tree)"
want "ALL CHECKS PASSED"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
