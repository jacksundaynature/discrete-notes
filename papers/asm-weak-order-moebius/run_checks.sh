#!/bin/bash
# Needs Python 3 (standard library) and g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder (and to output/ with --write).
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
for p in families partitions bounds asm_top; do g++ -O2 -std=c++17 -pthread -o "$t/$p" programs/$p.cpp & done; wait
for p in families partitions bounds asm_top; do [ -x "$t/$p" ] || exit 1; done
python3 programs/example.py >"$t/example.txt" 2>&1 & a=$!
python3 programs/asm_small.py 3 4 5 6 >"$t/asm_small.txt" 2>&1 & b=$!
{ "$t/families" 2 && "$t/families" 3 && "$t/families" 4 && "$t/families" 5; } >"$t/families.txt" 2>&1 & c=$!
{ "$t/partitions" 2 && "$t/partitions" 3 && "$t/partitions" 4 && "$t/partitions" 5; } >"$t/partitions.txt" 2>&1 & d=$!
"$t/bounds" >"$t/bounds.txt" 2>&1 & e=$!
{ "$t/asm_top" 3 && "$t/asm_top" 4 && "$t/asm_top" 5 && "$t/asm_top" 6 && "$t/asm_top" 7; } >"$t/asm_top.txt" 2>&1 & g=$!
f=0; for p in $a $b $c $d $e $g; do wait $p || f=1; done
for x in example asm_small families partitions bounds asm_top; do
  [ "$1" = --write ] && cp "$t/$x.txt" output/
  if cmp -s "$t/$x.txt" "output/$x.txt"; then echo "ok   $x: same as output/$x.txt"; else echo "FAIL $x differs from output/$x.txt"; f=1; fi
done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
