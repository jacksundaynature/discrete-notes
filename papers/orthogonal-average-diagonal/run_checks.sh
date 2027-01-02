#!/bin/bash
# Python 3; constdiag.py and numeric.py also need numpy. Exit status 0 only if the exact checks and the construction succeed.
# The experiments of numeric.py (about one minute, results depend on the machine) run only with: bash run_checks.sh numeric
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0 OPENBLAS_NUM_THREADS=1
f=0
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
t=$(mktemp) || exit 1
python3 programs/exact.py >"$t" 2>&1 & p=$!
a=$(python3 programs/constdiag.py 2>&1) || f=1
wait $p || f=1
same constdiag "$a"; same exact "$(cat "$t")"; rm -f "$t"
if [ "$1" = numeric ]; then for x in star cyclic sym random; do python3 programs/numeric.py $x & done; wait; fi
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
