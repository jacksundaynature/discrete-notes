#!/bin/bash
# Python 3 (standard library only). Exit status 0 only if every check succeeds. Two processes, no temporary files left.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
f=0
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
t=$(mktemp) || exit 1
python3 programs/homology.py 13 >"$t" 2>&1 & p=$!
b=$(python3 programs/lemmas.py 2>&1) || f=1
wait $p || f=1
same homology13 "$(cat "$t")"; same lemmas "$b"; rm -f "$t"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
