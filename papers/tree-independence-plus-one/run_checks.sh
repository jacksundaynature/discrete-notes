#!/bin/bash
# needs a C compiler (clang or gcc).  exit status 0 only if every check succeeds.  about half a minute, one thread
cd "$(dirname "$0")" || exit 1
CC=$(command -v clang || command -v gcc) || exit 1
D=$(mktemp -d) || exit 1; f=0
"$CC" -O2 -o "$D/widths" programs/widths.c || exit 1
for m in 2 1; do for n in 1 2 3 4 5 6; do "$D/widths" $n $m || f=1; done; done > "$D/out"
cat "$D/out"
want(){ if grep -qxF -- "$1" "$D/out"; then :; else echo "FAIL $1"; f=1; fi; }
g=(0 1 2 4 11 34 156)
for n in 1 2 3 4 5 6; do
  k=${g[$n]}; td=$k; [ $n -ge 5 ] && td=skipped
  want "n=$n m=2 graphs=$k treewidth+1=$k pathwidth+1=$k treedepth+1=$td treewidth-failures=0 of-which-edgeless=0"
  grep -q "^n=$n m=1 graphs=$k treewidth+1=$((k-1)) .*treewidth-failures=1 of-which-edgeless=1$" "$D/out" || { echo "FAIL n=$n m=1"; f=1; }
done
rm -f "$D/widths" "$D/out"; rmdir "$D"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
