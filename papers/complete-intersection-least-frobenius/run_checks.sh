#!/bin/bash
# Python 3 (standard library only). Exit status 0 only if every check succeeds. One thread, no temporary files.
# The Lean file is checked separately (lean/README.md).
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
unset PYTHONOPTIMIZE   # the programs use assert
f=0
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
want(){ if grep -qF -- "$1" <<< "$2"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
e=$(cd programs && python3 enumerate_ci.py 150 6 40 2>&1) || f=1; same enum150 "$e"
want "violations of Theorem 1: 0" "$e"
want "every equality case is T_k(q)" "$e"
p=$(cd programs && python3 presentations.py 16 2>&1) || f=1; same presentations16 "$p"
want "same set as gluing enumeration: True 103 103" "$p"
t=$(python3 programs/e3_construction.py 1000000 2>&1) || f=1; same e3_construction_1e6 "$t"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
