#!/bin/sh
# usage: sh run_all.sh        (about a minute)
#        sh run_all.sh long   (also the 15-edge run: about 10 minutes, 1.5 GB)
set -e
cd "$(dirname "$0")/programs"
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d); trap 'rm -f "$T/trvg14" "$T/codexrep"; rmdir "$T"' EXIT
c++ -std=c++17 -O2 -o "$T/trvg14" trvg14.cpp
c++ -std=c++17 -O2 -o "$T/codexrep" codex/reproduce.cpp
mkdir -p output
"$T/trvg14" selftest > output/selftest.txt
"$T/trvg14" all 14 > output/all14.txt
"$T/trvg14" ineq 14 | tail -1 > output/ineq.txt
"$T/trvg14" reduce 14 | grep -v '^edges' > output/reduce.txt
for t in "3 9" "3 10" "4 12" "2 9" "3 11" "4 13"; do "$T/trvg14" dn $t; done > output/dn.txt
python3 conj12.py > output/conj12.txt
for s in 1 2 3; do python3 attach_check.py $s 2000; done > output/attach_check.txt
"$T/codexrep" > output/codex_reproduce.txt
if [ "$1" = long ]; then "$T/trvg14" all 15 > output/all15.txt; fi
tail -n 2 output/*.txt
