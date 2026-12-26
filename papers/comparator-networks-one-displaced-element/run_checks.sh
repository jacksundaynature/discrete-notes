#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler (CXX, default c++).  exit status 0 only if every check prints the expected line.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
unset PYTHONOPTIMIZE   # with it Python would skip the assertions
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/search" "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
"${CXX:-c++}" -O2 -std=c++17 -o "$T/search" programs/search.cpp || exit 1
{ python3 programs/verify.py 20 400 6
  for n in 3 4 5 6 7; do for d in 1 2 3 4 5 6; do if [ $d -lt $n ]; then for c in D T; do "$T/search" $c $n 400000 $d 2>/dev/null; done; fi; done; done; } > "$T/log" 2>&1
cat "$T/log"; echo ----
want "A ok: 190 (n,d) pairs up to n=20, both classes; 4498 deletions all fail; wrong-d controls fail"
want "B ok: 2 <= n <= 6, all d, both classes"
if grep -q "^C ok: .* lemma holds in all, .*; control d=2: 9 uncharged windows$" "$T/log"; then echo "ok   C"; else echo "FAIL C"; f=1; fi
for n in 3 4 5 6 7; do for d in 1 2 3 4 5 6; do if [ $d -lt $n ]; then
  m=$((2*n-3)); [ $d = 1 ] && m=$((n-1)); [ $d = 2 ] && m=$((n-1+(n-1)/2))
  want "D n=$n D=$d min=$m"; want "T n=$n D=$d min=$m"; fi; done; done
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
