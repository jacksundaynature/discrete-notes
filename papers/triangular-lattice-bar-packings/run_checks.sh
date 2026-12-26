#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler (CXX, default c++).  exit status 0 only if every check prints the expected line.  about 25 minutes, 2.3 GB of memory, 1.3 GB in the temporary folder
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T"/windows "$T"/strip "$T"/strip_check "$T"/g "$T"/g.pot "$T"/small "$T"/small.pot "$T"/control "$T"/control.pot "$T"/control.c "$T"/side "$T"/side_second "$T"/side_bars "$T"/labels "$T"/lab "$T"/bar "$T"/thi "$T"/log "$T"/bad1 "$T"/windows_any "$T"/windows_blocks "$T"/windows_second "$T"/m4/*; rmdir "$T"/m4; rmdir "$T"' EXIT
f=0
want(){ if grep -qF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
ex(){ w=$1; shift; "$@"; r=$?; [ "$r" = "$w" ] || echo "UNEXPECTED STATUS $r: $*"; }
mkdir "$T/m4" || exit 1
for p in windows windows_any windows_blocks windows_second strip strip_check side side_second side_bars labels; do "${CXX:-c++}" -O2 -std=c++17 -pthread -w -o "$T/$p" programs/$p.cpp || exit 1; done
"${CXX:-c++}" -O2 -std=c++17 -w -o "$T/m4/third" programs/windows_third.cpp || exit 1
"${CXX:-c++}" -O2 -std=c++17 -w -o "$T/m4/fourth" programs/windows_fourth.cpp || exit 1
cp data/windows_141.txt "$T/m4/cert_141.txt"; cp data/windows_141_dual.txt "$T/m4/dual_141.txt"; printf '2 2 1 4294967297 100 2\n1 1\n0 0 0 0\n1 0 1 0\n2147483648 1 0\n2147483648 1 1\n' > "$T/m4/large"
P=$PWD; cp data/windows_111.txt "$T/m4/cert_111.txt"; cp data/windows_111_dual.txt "$T/m4/dual_111.txt"; python3 programs/windows_m4.py control "$T/m4" || exit 1
awk 'NR==1{print 0;next}{$4=0;print}' data/windows_111_dual.txt > "$T/m4/zero"; awk 'NR==9{$5=$5+1}1' data/windows_111.txt > "$T/m4/sum"
D=data/windows_111_dual.txt
awk 'NR==9{$5=$5+1}1' data/windows_57.txt > "$T/bad1"
{ python3 programs/packings.py; python3 programs/lemma.py; python3 programs/inequalities.py; python3 programs/ceilings.py
  ex 0 "$T/windows" data/windows_21.txt 12 data/windows_21_dual.txt; ex 1 "$T/windows" data/windows_21.txt 13 data/windows_21_dual.txt
  ex 0 "$T/windows" data/windows_57.txt 210 data/windows_57_dual.txt; ex 1 "$T/windows" data/windows_57.txt 211 data/windows_57_dual.txt
  ex 3 "$T/windows" "$T/bad1" 210 data/windows_57_dual.txt
  python3 programs/windows_m4.py
  bl(){ python3 programs/windows_blocks.py "$1" "$2" $3 $4 60 "$T/windows_blocks"; }; E=data/windows_141_dual.txt
  ex 0 bl data/windows_111.txt $D 106975 6; ex 1 bl data/windows_111.txt $D 106976 6; ex 1 bl "$T/m4/moved" "$T/m4/moved_dual" 106975 6; ex 3 bl data/windows_111.txt "$T/m4/zero" 106976 6; ex 3 bl "$T/m4/sum" $D 106975 6
  ex 0 bl data/windows_141.txt $E 108682 7; ex 1 bl data/windows_141.txt $E 108683 7
  for t in 108682 108683; do ex 0 python3 programs/windows_second.py data/windows_141.txt $E $t "$T/windows_second"; done
  (cd "$T/m4" && ./fourth cert_141.txt 108682 2> /dev/null); "$T/windows_blocks" 0 < "$T/m4/large" > /dev/null; echo "weights 2^31: exit status $?"
  ex 0 "$T/windows_any" data/windows_111.txt 106975 $D; ex 1 "$T/windows_any" data/windows_111.txt 106976 $D
  for t in 106975 106976; do ex 0 python3 programs/windows_second.py data/windows_111.txt $D $t "$T/windows_second"; (cd "$T/m4" && ex 0 ./third cert_111.txt $t); done
  ex 1 "$T/windows_any" "$T/m4/moved" 106975 "$T/m4/moved_dual"; ex 0 python3 programs/windows_second.py "$T/m4/moved" "$T/m4/moved_dual" 106975 "$T/windows_second"
  ex 3 "$T/windows_any" "$T/m4/sum" 106975 $D; ex 3 "$T/windows_any" data/windows_111.txt 106976 "$T/m4/zero"
  ex 1 python3 programs/windows_second.py data/windows_111.txt "$T/m4/zero" 106976 "$T/windows_second" 2>&1 | tail -1 | sed "s/^/M = 0: /"
  for a in "2 2" "3 5" "4 8" "5 12" "6 16" "7 20" "8 25" "9 30"; do set -- $a; ex 0 "$T/side" $1 0 0 $(($2-1)); ex 0 "$T/side" $1 0 0 $2; "$T/side_second" $1 | grep "^k=" | cut -d" " -f1-3; done
  python3 programs/one_side.py
  for k in $(seq 2 60); do ex 0 "$T/labels" $k 6000000; done > "$T/lab" 2>&1; for k in $(seq 2 20); do ex 0 "$T/side_bars" $k 1000000 3000000; done > "$T/bar" 2>&1
  python3 programs/side_third.py $(seq 2 17) > "$T/thi" 2>&1
  awk '$1=="k"&&$2==NR+1&&$4==$6&&$7=="equal"{n++}END{print "labels: k 2 to 60, r_k = D_k in "n+0" of "NR" cases"}' "$T/lab"
  awk 'NR==FNR{d[$2]=$6;next}$1=="k"&&$2==FNR+1&&$4==d[$2]&&!/limit/{n++}END{print "side_bars: k 2 to 20, d_k = D_k in "n+0" of "FNR" cases"}' "$T/lab" "$T/bar"
  awk -F'[:,]' 'NR==FNR{split($0,q," ");d[q[2]]=q[6];next}$2+0==FNR+1&&$4+0==d[$2+0]&&/"feasible_below_D": false/{n++}END{print "side_third: k 2 to 17, nothing below D_k in "n+0" of "FNR" cases"}' "$T/lab" "$T/thi"
  for k in 5 8 13; do "$T/labels" $k 1000000 1 | cut -d" " -f1-7; done
  ex 0 python3 programs/strip_small.py "$T/strip" "$T/strip_check" "$T"; ex 0 python3 programs/strip_controls.py "$T/strip" "$T/strip_check" "$T"
  for k in 3 4 5; do { read -r a H S mu; W=$(cat); } < data/strip_k$k.txt
    ex 0 "$T/strip" $k $H 120 build "$T/g"; echo "360 60 $mu $W" | ex 0 "$T/strip" $k $H 120 dump "$T/g"; rm -f "$T/g"
    echo "$W" | ex 0 "$T/strip_check" $k $H $mu $S "$T/g.pot"; echo "$W" | ex 1 "$T/strip_check" $k $H $((mu+1)) $S "$T/g.pot"; rm -f "$T/g.pot"; done; } > "$T/log" 2>&1
cat "$T/log"; echo ----
want "packings: invalid 0, controls detected 140 of 140"
want "lemma 5: cases 828 wrong 0, reversed bit detected 828"
want "segments: cases 1860 wrong 0, discrete bit out of range 64 of 560"
want "sides: packings 14 wrong 0"
want "windows_21.txt: packings 7 wrong 0, Lambda [8, 8, 8]"
want "windows_57.txt: packings 7 wrong 0, Lambda [187, 187, 187]"
want "strip k 3: packings 2 wrong 0"; want "strip k 4: packings 3 wrong 0"; want "strip k 5: packings 2 wrong 0"
want "ceiling m 2: D 36 n 16 value 16/9, windows missed [0, 0], one position left out: missed 4 to 7"; want "ceiling m 4: D 98 n 12 value 96/49, windows missed [0, 0], one position left out: missed 14 to 20"; want "ceiling m 6: D 289 n 16 value 576/289, windows missed [0, 0], one position left out: missed 30 to 42"
want "controls: removed bars detected 41 of 41"
want "windows 21 patterns 90 S 30: minimum weight >= 12 proved"; want "cover of weight 12 < 13"
want "windows 57 patterns 192 S 510: minimum weight >= 210 proved"; want "cover of weight 210 < 211"
want "windows_111.txt: Lambda [150111, 150111, 150111]"; want "windows_111.txt: packings 12 wrong 0"; want "control for 111: one weight larger by 1, average correct: False"; want "control for 141: one weight larger by 1, average correct: False"
want "windows_141.txt: Lambda [190426, 190426, 190426]"; want "windows_141.txt: packings 12 wrong 0"; want "larger than the other three exactly from 76"
want "blocks: windows 111 positions 606; no family of weight < 106975"; want "blocks: windows 111 positions 606; least weight 106975 (< 106976)"; want "blocks: windows 111 positions 606; least weight 103976 (< 106975)"
want "blocks: windows 141 positions 708; no family of weight < 108682"; want "blocks: windows 141 positions 708; least weight 108682 (< 108683)"; want "invalid input"
want "Q 141 LISTED 708 CANDIDATES 708 ZERO 0 PATTERNS 642"; want "RESULT threshold=108682 found=0"; want "weights 2^31: exit status 3"
want "patterns from the geometry: 708 sums {1000000} Lambda [190426, 190426, 190426]"; want "second program: no family of weight < 108682"; want "second program: least weight 108682 (< 108683)"
want "exactly from 36 and larger than the bound for even k exactly from 48"; want "Theorem 1(d) is the largest for 10 to 51, 53, 54, 55, 57, 59"; want "Theorem 6, k = 10, 20, ..., 60: 1.2881 1.4410 1.5026 1.5358 1.5566 1.5857"
want "windows 111 patterns 552 S 1000000: minimum weight >= 106975 proved"; want "cover of weight 106975 < 106976"; want "cover of weight 103976 < 106975"
want "patterns from the geometry: 606 sums {1000000} Lambda [150111, 150111, 150111]"; want "second program: no family of weight < 106975"; want "second program: least weight 106975 (< 106976)"; want "second program: least weight 103976 (< 106975)"
want "CANDIDATES 606 ZERO_POSITIONS 24 PATTERNS 552"; want "THRESHOLD 106975 found=0"; want "WITNESS cost=106975"; want "M = 0: AssertionError: invalid pruning numbers"
want "construction: k 2 to 60 wrong 0, removed bars detected 347 of 347"; want "lemma 11: blocked rows 4350 wrong 0"
want "lemmas 12 to 14: label sets 65647 wrong 0 0 0"; want "closed form: k 2 to 2999 wrong 0"; want "comparison with the certificate of 57 windows only: larger for 10 to 55, 57, 59: True"
want "labels: k 2 to 60, r_k = D_k in 59 of 59 cases"; want "side_bars: k 2 to 20, d_k = D_k in 19 of 19 cases"; want "side_third: k 2 to 17, nothing below D_k in 16 of 16 cases"
want "k 5 r 10 D 12 DIFFERENT"; want "k 8 r 22 D 25 DIFFERENT"; want "k 13 r 46 D 51 DIFFERENT"
for a in "2 2" "3 5" "4 8" "5 12" "6 16" "7 20" "8 25" "9 30"; do set -- $a; want "side k $1: no configuration of deficiency <= $(($2-1))"; want "side k $1: least deficiency $2"; want "k=$1 status=EXACT minimum=$2"; done
want "strips from the definition: 7 of 7 as expected"; want "strip controls: 35 of 35 as expected"
for a in "3 9 5714007 1820168772 180987" "4 8 16491494 3786594256 102564" "5 7 10917116 1888568976 66264"; do set -- $a
  want "k $1 h $2 states $3 transitions $4 least slack 0 mu $5 S 1000000 : OK, t(k) >= k*mu/S"; want "k $1 h $2 states $3 transitions $4 least slack -1 mu $(($5+1)) S 1000000 : FAILS"; done
if grep -q "UNEXPECTED" "$T/log"; then f=1; fi
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
