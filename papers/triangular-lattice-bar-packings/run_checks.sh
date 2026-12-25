#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler (CXX, default c++).  exit status 0 only if every check prints the expected line.  about 13 minutes, 500 MB
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T"/windows "$T"/cells "$T"/cells_second "$T"/side "$T"/side_second "$T"/side_bars "$T"/labels "$T"/lab "$T"/bar "$T"/thi "$T"/log "$T"/bad1 "$T"/bad2; rmdir "$T"' EXIT
f=0
want(){ if grep -qF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
ex(){ w=$1; shift; "$@"; r=$?; [ "$r" = "$w" ] || echo "UNEXPECTED STATUS $r: $*"; }
for p in windows cells cells_second side side_second side_bars labels; do "${CXX:-c++}" -O2 -std=c++17 -w -o "$T/$p" programs/$p.cpp || exit 1; done
awk 'NR==9{$5=$5+1}1' data/windows_57.txt > "$T/bad1"; awk 'NR==9{$4=$4+1}1' data/cells_k3.txt > "$T/bad2"
{ python3 programs/packings.py; python3 programs/lemma.py; python3 programs/inequalities.py
  ex 0 "$T/windows" data/windows_21.txt 12 data/windows_21_dual.txt; ex 1 "$T/windows" data/windows_21.txt 13 data/windows_21_dual.txt
  ex 0 "$T/windows" data/windows_57.txt 210 data/windows_57_dual.txt; ex 1 "$T/windows" data/windows_57.txt 211 data/windows_57_dual.txt
  ex 3 "$T/windows" "$T/bad1" 210 data/windows_57_dual.txt; ex 3 "$T/cells" "$T/bad2"
  for a in "2 2" "3 5" "4 8" "5 12" "6 16" "7 20" "8 25" "9 30"; do set -- $a; ex 0 "$T/side" $1 0 0 $(($2-1)); ex 0 "$T/side" $1 0 0 $2; "$T/side_second" $1 | grep "^k=" | cut -d" " -f1-3; done
  python3 programs/one_side.py
  for k in $(seq 2 60); do ex 0 "$T/labels" $k 6000000; done > "$T/lab" 2>&1; for k in $(seq 2 20); do ex 0 "$T/side_bars" $k 1000000 3000000; done > "$T/bar" 2>&1
  python3 programs/side_third.py $(seq 2 17) > "$T/thi" 2>&1
  awk '$1=="k"&&$2==NR+1&&$4==$6&&$7=="equal"{n++}END{print "labels: k 2 to 60, r_k = D_k in "n+0" of "NR" cases"}' "$T/lab"
  awk 'NR==FNR{d[$2]=$6;next}$1=="k"&&$2==FNR+1&&$4==d[$2]&&!/limit/{n++}END{print "side_bars: k 2 to 20, d_k = D_k in "n+0" of "FNR" cases"}' "$T/lab" "$T/bar"
  awk -F'[:,]' 'NR==FNR{split($0,q," ");d[q[2]]=q[6];next}$2+0==FNR+1&&$4+0==d[$2+0]&&/"feasible_below_D": false/{n++}END{print "side_third: k 2 to 17, nothing below D_k in "n+0" of "FNR" cases"}' "$T/lab" "$T/thi"
  for k in 5 8 13; do "$T/labels" $k 1000000 1 | cut -d" " -f1-7; done
  for a in "3 17769" "4 10184" "5 6440"; do set -- $a
    ex 0 "$T/cells" data/cells_k$1.txt $2 data/cells_k$1_dual.txt 17 64; ex 1 "$T/cells" data/cells_k$1.txt $(($2+1)) data/cells_k$1_dual.txt 17 64
    echo "second program, k $1: $("$T/cells_second" data/cells_k$1.txt $2 6000000 data/cells_k$1_dual.txt 17 64 2> /dev/null)"; done; } > "$T/log" 2>&1
cat "$T/log"; echo ----
want "packings: invalid 0, controls detected 140 of 140"
want "lemma 5: cases 828 wrong 0, reversed bit detected 828"
want "segments: cases 1860 wrong 0, discrete bit out of range 64 of 560"
want "sides: packings 14 wrong 0"
want "windows_21.txt: packings 7 wrong 0, Lambda [8, 8, 8]"
want "windows_57.txt: packings 7 wrong 0, Lambda [187, 187, 187]"
want "cells k 3: packings 2 wrong 0"; want "cells k 4: packings 3 wrong 0"; want "cells k 5: packings 2 wrong 0"
want "controls: removed bars detected 41 of 41"
want "windows 21 patterns 90 S 30: minimum weight >= 12 proved"; want "cover of weight 12 < 13"
want "windows 57 patterns 192 S 510: minimum weight >= 210 proved"; want "cover of weight 210 < 211"
want "direction 1 has sum 100001, not 100000"
want "construction: k 2 to 60 wrong 0, removed bars detected 347 of 347"; want "lemma 11: blocked rows 4350 wrong 0"
want "lemmas 12 to 14: label sets 65647 wrong 0 0 0"; want "closed form: k 2 to 2999 wrong 0"; want "comparison: larger for 10 to 55, 57, 59: True"
want "labels: k 2 to 60, r_k = D_k in 59 of 59 cases"; want "side_bars: k 2 to 20, d_k = D_k in 19 of 19 cases"; want "side_third: k 2 to 17, nothing below D_k in 16 of 16 cases"
want "k 5 r 10 D 12 DIFFERENT"; want "k 8 r 22 D 25 DIFFERENT"; want "k 13 r 46 D 51 DIFFERENT"
for a in "2 2" "3 5" "4 8" "5 12" "6 16" "7 20" "8 25" "9 30"; do set -- $a; want "side k $1: no configuration of deficiency <= $(($2-1))"; want "side k $1: least deficiency $2"; want "k=$1 status=EXACT minimum=$2"; done
for a in "3 17769" "4 10184" "5 6440"; do set -- $a
  want "k $1 cells 61 S 100000: minimum weight >= $2 proved"; want "k $1: configuration of weight $2 < $(($2+1))"; want "second program, k $1: EXACT_MIN $2"; done
if grep -q "UNEXPECTED" "$T/log"; then f=1; fi
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
