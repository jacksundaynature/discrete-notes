#!/bin/bash
# Python 3 (standard library only). Exit status 0 only if every check succeeds. Two processes, no temporary files left.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
f=0
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
t=$(mktemp) || exit 1
python3 programs/lists.py >"$t" 2>&1 & p=$!
a=$(python3 programs/example.py 2>&1) || f=1
wait $p || f=1
same example "$a"; same lists "$(cat "$t")"; rm -f "$t"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
