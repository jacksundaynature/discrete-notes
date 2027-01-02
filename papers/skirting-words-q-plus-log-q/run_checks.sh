#!/bin/bash
# Needs g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
# Options: --long also runs the computations for r=4; --write replaces the files in output/.
cd "$(dirname "$0")" || exit 1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
for p in families direct constructions pairs; do g++ -O3 -std=c++17 -pthread -o "$t/$p" programs/$p.cpp || exit 1; done
f=0; L="families direct constructions"
{ "$t/families" 2 && "$t/families" 3; } >"$t/families.txt" 2>&1 || f=1
{ "$t/direct" 2 3 5 4 6 4 7 && "$t/direct" 3 5 8 6 9 6 10 6 11 6 12 6 13; } >"$t/direct.txt" 2>&1 || f=1
"$t/constructions" >"$t/constructions.txt" 2>&1 || f=1
case " $* " in *" --long "*) L="$L families4 pairs4"
  for n in 10 11 12; do "$t/pairs" 4 11 $n || f=1; done >"$t/pairs4.txt" 2>/dev/null
  "$t/families" 4 >"$t/families4.txt" 2>&1 || f=1;; esac
for x in $L; do
  case " $* " in *" --write "*) cp "$t/$x.txt" output/;; esac
  if cmp -s "$t/$x.txt" "output/$x.txt"; then echo "ok   $x: same as output/$x.txt"; else echo "FAIL $x differs from output/$x.txt"; f=1; fi
done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
