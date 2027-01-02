#!/bin/bash
# Python 3 (standard library only). Exit status 0 only if every check succeeds. One thread, no temporary files.
# The Lean file is checked separately (lean/README.md).
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
unset PYTHONOPTIMIZE   # the programs use assert
f=0
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
a=$(python3 programs/criterion.py 2>&1) || f=1; same criterion "$a"
b=$(python3 programs/matrices.py 2>&1) || f=1; same matrices "$b"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
