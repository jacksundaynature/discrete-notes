#!/bin/sh
# usage: sh run_all.sh        (about 3 minutes)
#        sh run_all.sh long   (also the independent r=4 check: about 10 more minutes)
# The binaries are built in a fresh temporary directory, which is left in place.
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
echo "build directory: $T"
for f in wbad wbad_lines check_noSym check_noSym_r4lines; do c++ -std=c++17 -O3 -o "$T/$f" programs/$f.cpp; done
mkdir -p output
# controls with known values: (p,r) = (2,2) (2,3) (3,1) (5,1) (3,2) (5,2)
for a in "2 2 7" "2 3 9" "3 1 7" "3 2 11" "5 1 11" "5 2 19"; do "$T/wbad" $a; done > output/controls.txt
"$T/wbad" 3 3 15 > output/p3r3.txt
"$T/check_noSym" 13 > output/check_r3.txt
"$T/wbad_lines" 3 3 13 x > output/lines_p3r3.txt
"$T/wbad_lines" 3 4 17 x > output/lines_p3r4.txt
python3 -I programs/verify_lower.py > output/verify_lower.txt
if [ "$1" = long ]; then
  mkdir -p output/check_r4
  v=1
  while [ $v -le 80 ]; do "$T/check_noSym_r4lines" 13 $v $((v+1)) > output/check_r4/branch_$v.txt; v=$((v+1)); done
  python3 -I programs/summarize_r4.py output/check_r4 > output/check_r4_summary.txt
fi
