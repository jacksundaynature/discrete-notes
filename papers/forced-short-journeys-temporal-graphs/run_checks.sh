#!/bin/bash
# Needs Python 3 (standard library) and g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
g++ -O2 -std=c++17 -o "$t/ex" programs/exhaustive.cpp || exit 1
{ for n in 3 4 5 6; do "$t/ex" graphs $n 14 || exit 1; done; } >"$t/exhaustive_graphs.txt" 2>&1 & a=$!
{ for n in 6 7 8 9; do "$t/ex" paths $n 20 || exit 1; done; } >"$t/exhaustive_paths.txt" 2>&1 & b=$!
{ python3 programs/construct.py uniform 16 && python3 programs/construct.py average 24 && python3 programs/construct.py threshold; } >"$t/construct.txt" 2>&1 & c=$!
python3 programs/construct.py example >"$t/example.txt" 2>&1 & d=$!
f=0; for p in $a $b $c $d; do wait $p || f=1; done
for x in exhaustive_graphs exhaustive_paths construct example; do
  [ "$1" = --write ] && cp "$t/$x.txt" output/
  if cmp -s "$t/$x.txt" "output/$x.txt"; then echo "ok   $x: same as output/$x.txt"; else echo "FAIL $x differs from output/$x.txt"; f=1; fi
done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
