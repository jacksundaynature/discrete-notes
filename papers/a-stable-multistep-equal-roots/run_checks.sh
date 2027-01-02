#!/bin/bash
# Python 3 with mpmath. Exit status 0 only if every check succeeds. Seven processes, no temporary files left.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
f=0
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
t=$(mktemp -d) || exit 1
for k in 2 3 4 5 6 7; do python3 programs/random_methods.py $k >"$t/$k" 2>&1 & p[$k]=$!; done
a=$(python3 programs/optimal.py 2>&1) || f=1
for k in 2 3 4 5 6 7; do wait ${p[$k]} || f=1; done
same optimal "$a"; same random_methods "$(cat "$t"/[2-7])"; rm -rf "$t"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
