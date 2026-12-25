#!/bin/bash
# Python 3 (standard library only).  exit status 0 only if every check prints the expected line.  about 30 seconds, one thread
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
T=$(mktemp) || exit 1; trap 'rm -f "$T"' EXIT; f=0
want(){ if grep -qF -- "$1" "$T"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
for p in test_small.py test_cases.py regression.py two.py; do echo "== $p"; python3 $p || { f=1; echo "FAILED $p"; }; done > "$T" 2>&1
cat "$T"; echo ----
grep -q "FAILED" "$T" && f=1
want "small: graphs 41 pairs 90749 bad 0"
want "all pairs 75951 bad 0"
want "cases of the proof without a test: []"
want "; pairs where one exchange is enough: 0"
want "regression: input correct True ; the wrong exchange destroys the code True ; seeds 200 failures 0"
want "smaller by a union: [(11, 'cycle', 7, 'union', (6, (5, 6), True)), (13, 'cycle', 8, 'union', (7, (5, 8), True))]"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
