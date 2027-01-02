#!/bin/bash
# Needs bash, Python 3 (standard library) and g++ (C++17). Writes only to a temporary folder.
# run_checks.sh        short version, about two minutes on 4 cores
# run_checks.sh full   everything except most of the slow second checks (under an hour)
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
J=${JOBS:-4}; t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
for p in generate select check_pieces check_pieces2 poles poles2 girth6; do g++ -O3 -std=c++17 -o "$t/$p" programs/$p.cpp || exit 1; done
f=0; say(){ if [ "$1" = 0 ]; then echo "ok   $2"; else echo "FAIL $2"; f=1; fi; }
max=10; [ "$1" = full ] && max=11
known=(0 0 0 1 1 2 5 13 38 149 703 4132); pieces=(0 0 0 0 1 0 1 2 3 2 10 10)
for n in $(seq 3 $max); do
  seq 0 15 | xargs -P$J -I{} sh -c "$t/generate $n {} 16 > $t/p_{}"; cat "$t"/p_* | sort -k1,1 -u > "$t/g$n"; rm "$t"/p_*
  "$t/select" < "$t/g$n" > "$t/c$n" 2>/dev/null || f=1
  [ "$(wc -l < "$t/g$n")" = ${known[$n]} ] && [ "$(wc -l < "$t/c$n")" = ${pieces[$n]} ]; say $? "$((2*n)) vertices: ${known[$n]} graphs, ${pieces[$n]} pieces with an extremal signing"
done
run(){ # program, n, parts that are run, parts in all
  seq 0 $(($3-1)) | xargs -P$J -I{} sh -c "$t/$1 $t/c$2 {} $4 > $t/r_{}"; cat "$t"/r_* > "$t/r"; rm "$t"/r_*
  [ "$(grep -c 'failures 0$' "$t/r")" = $(($3*${pieces[$2]})) ] && ! grep -v 'failures 0$' "$t/r" >/dev/null && ! grep 'not extremal [1-9]' "$t/r" >/dev/null
  say $? "$1: pieces with $((2*$2)) vertices, $3 of $4 parts"; }
if [ "$1" = full ]; then for n in 4 6 7 8 9 10 11; do run check_pieces $n 16 16; done; for n in 4 6 7 8 9; do run check_pieces2 $n 16 16; done; run check_pieces2 10 4 256
else for n in 4 6 7 8; do run check_pieces $n 4 4; done; run check_pieces 9 4 16; run check_pieces 10 4 256
  for n in 4 6 7; do run check_pieces2 $n 4 4; done; run check_pieces2 8 4 64; run check_pieces2 9 4 512; fi
"$t/poles" | tee "$t/pole" | grep -q 'failures 0$'; say $? "poles: $(cat "$t/pole")"
if [ "$1" = full ]; then "$t/poles2" 0 64 > "$t/p2"; w="cases 3840, failures 0"; else "$t/poles2" 0 512 > "$t/p2"; w="cases 480, failures 0"; fi
[ "$(cat "$t/p2")" = "$w" ]; say $? "poles2 (sample): $w"
python3 programs/examples.py output/pieces.txt > "$t/examples.txt"; cmp -s "$t/examples.txt" output/examples.txt; say $? "examples.py: same as output/examples.txt"
for n in $(seq 7 $max); do "$t/girth6" < "$t/g$n"; done | grep '^[0-9]' > "$t/girth6.txt"; grep '^[0-9]' output/girth6.txt | head -n $((max-6)) | cmp -s - "$t/girth6.txt"; say $? "girth6: same numbers as output/girth6.txt"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
