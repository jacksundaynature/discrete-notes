#!/bin/bash
# Needs Python 3 (standard library) and g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
g++ -O2 -std=c++17 -pthread -o "$t/full" programs/check_full.cpp && g++ -O2 -std=c++17 -o "$t/small" programs/small_graphs.cpp || exit 1
python3 programs/check_certificate.py 1 >"$t/theorem1.txt" 2>&1 & a=$!
python3 programs/check_certificate.py 2 >"$t/theorem2.txt" 2>&1 & b=$!
{ "$t/full" programs/certificate1.json && "$t/full" programs/certificate2.json; } >"$t/full.txt" 2>&1 & c=$!
{ "$t/small" A && "$t/small" B && "$t/small" C; } >"$t/small_graphs.txt" 2>&1 & d=$!
f=0; for p in $a $b $c $d; do wait $p || f=1; done
for x in theorem1 theorem2 full small_graphs; do
  [ "$1" = --write ] && cp "$t/$x.txt" output/
  if cmp -s "$t/$x.txt" "output/$x.txt"; then echo "ok   $x: same as output/$x.txt"; else echo "FAIL $x differs from output/$x.txt"; f=1; fi
done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
