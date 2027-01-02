#!/bin/bash
# Needs g++ (C++17) and Python 3 (standard library). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
# Options: --full (adds a <= 50000 and m = 4*10^7, about 2.5 minutes), --write (replaces the files in output/).
cd "$(dirname "$0")" || exit 1
here=$PWD
export PYTHONDONTWRITEBYTECODE=1
full=; write=; for a in "$@"; do [ "$a" = --full ] && full=1; [ "$a" = --write ] && write=1; done
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
O="-O3 -march=native -std=c++17 -pthread"
g++ $O -o "$t/boundary" programs/boundary.cpp && g++ $O -o "$t/front" programs/front.cpp || exit 1
f=0
cmpfile() { [ "$write" ] && cp "$t/$1" output/; if cmp -s "$t/$1" "output/$1"; then echo "ok   $1: same as output/$1"; else echo "FAIL $1 differs from output/$1"; f=1; fi; }
python3 programs/checks.py >"$t/checks.txt" & p=$!
"$t/boundary" 20000 >"$t/boundary.txt" || f=1
wait $p || f=1
for m in 10000 1000000 10000000; do "$t/front" $m || f=1; done >"$t/front.txt"
cmpfile checks.txt; cmpfile boundary.txt; cmpfile front.txt
if [ "$full" ]; then
  "$t/boundary" 50000 >"$t/boundary_large.txt" || f=1
  "$t/front" 40000000 >"$t/front_large.txt" || f=1
  cmpfile boundary_large.txt; cmpfile front_large.txt
fi
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
