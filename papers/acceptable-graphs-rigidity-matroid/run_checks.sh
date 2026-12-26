#!/bin/bash
# Python 3 (standard library only).  exit status 0 only if every check succeeds.  one thread, no temporary files
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
unset PYTHONOPTIMIZE   # the programs use assert
f=0
same(){ # name, output of the program: compare with output/name.txt
  if [ "$2" = "$(cat "output/$1.txt")" ]; then echo "ok   $1: same as output/$1.txt"; else echo "FAIL $1 differs from output/$1.txt"; f=1; fi; }
want(){ if grep -qF -- "$1" <<< "$2"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
search(){ for p in "2 5" "2 6" "2 7" "2 8" "3 6" "3 7" "3 8"; do python3 programs/search_d.py $p || return 1; done; }
v=$(python3 programs/verify.py 2>&1) || f=1; same verify "$v"
c=$(python3 programs/certificate_T.py 2>&1) || f=1; same certificate_T "$c"
s=$(python3 programs/seven.py 2>&1) || f=1; same seven "$s"
e=$(python3 programs/even.py programs 2>&1) || f=1; same even "$e"
d=$(search 2>&1) || f=1; same search "$d"
want "H8: d=2 n=8 edges=13 basis=True circuits=True isomorphic swaps=0/195" "$v"
want "H9: d=2 n=9 edges=15 basis=True circuits=True isomorphic swaps=0/315" "$v"
want "H11: d=2 n=11 edges=19 basis=True circuits=True isomorphic swaps=0/684" "$v"
want "control H8 with xy moved: d=2 n=8 edges=13 basis=True circuits=False" "$v"
want "certificate_T: ok" "$c"
want "seven: ok" "$s"
t=$(grep -o 'acceptable [0-9]*' <<< "$d" | tr '\n' ' ')
if [ "$t" = "acceptable 0 acceptable 2 acceptable 0 acceptable 2 acceptable 1 acceptable 3 acceptable 6 " ]; then echo "ok   table of Section 5"; else echo "FAIL table of Section 5"; f=1; fi
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
