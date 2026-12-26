#!/bin/sh
# repeats the computations and compares with output/ ; writes only to a temporary directory
set -e
cd "$(dirname "$0")"
T=$(mktemp -d)
export PYTHONDONTWRITEBYTECODE=1
c++ -O3 -std=c++17 programs/enum.cpp -o "$T/enum"
for a in "3 22" "3 23" "4 31" "4 32" "5 40" "5 41" "10 85" "10 86" "11 93" "11 94" "12 103" "12 104"; do "$T/enum" $a; done > "$T/enum.txt"
cmp "$T/enum.txt" output/enum.txt
python3 programs/cubes.py > "$T/sat.txt"
grep -v time "$T/sat.txt" > "$T/a"; grep -v time output/sat.txt > "$T/b"; cmp "$T/a" "$T/b"
python3 programs/words.py > "$T/words.txt"
python3 programs/verify.py "$T/words.txt"
python3 programs/verify.py output/words.txt > "$T/verify.txt"
cmp "$T/verify.txt" output/verify.txt
echo ALL CHECKS PASSED
