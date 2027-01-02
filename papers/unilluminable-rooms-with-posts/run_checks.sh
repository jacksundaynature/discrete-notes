#!/bin/bash
# Needs Python 3 (standard library) and g++ (C++17). Exit status 0 only if every check succeeds. Writes only to a temporary folder.
# Options: --full (adds 17 and 18 sides on T and 34 on S, a few minutes), --write (replaces the files in output/).
cd "$(dirname "$0")" || exit 1
here=$PWD
export PYTHONDONTWRITEBYTECODE=1
full=; write=; for a in "$@"; do [ "$a" = --full ] && full=1; [ "$a" = --write ] && write=1; done
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
mkdir "$t/src" && cp -r programs output paper.md "$t/src/" && cd "$t/src" || exit 1      # works on a copy
g++ -O2 -std=c++17 -pthread -o "$t/rooms" programs/rooms.cpp && g++ -O2 -std=c++17 -o "$t/walk" programs/walk.cpp || exit 1
c=$(nproc); f=0
cmpfile() { [ "$write" ] && { cp "$t/$1" output/; cp "$t/$1" "$here/output/"; }; if cmp -s "$t/$1" "output/$1"; then echo "ok   $1: same as output/$1"; else echo "FAIL $1 differs from output/$1"; f=1; fi; }
for n in 4 5 6 7 8 9 10 11 12 13 14 15 16; do "$t/rooms" T $n $c; done >"$t/triangles.txt"; cmpfile triangles.txt
for n in 12 14 16 18 20 22 24 26 28 30 32; do "$t/rooms" S $n $c; done >"$t/squares.txt"; cmpfile squares.txt
for x in "T 9" "T 10" "T 11" "T 12" "T 13" "T 14" "S 12" "S 14" "S 16" "S 18" "S 20" "S 22" "S 24" "S 26" "S 28"; do
  "$t/rooms" $x $c full >"$t/a"; "$t/walk" $x >"$t/b" 2>/dev/null || f=1
  if cmp -s "$t/a" "$t/b"; then echo "$x: both enumerations give the same $(wc -l <"$t/a") lines"; else echo "$x: DIFFERENT"; f=1; fi
done >"$t/compare.txt"; cmpfile compare.txt
python3 programs/families.py >"$t/families.txt" || f=1; cmpfile families.txt
if [ "$full" ]; then { "$t/rooms" T 17 $c; "$t/rooms" T 18 $c; "$t/rooms" S 34 $c; } >"$t/large.txt"; cmpfile large.txt; fi
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
