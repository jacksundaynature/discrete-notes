#!/bin/bash
# About 3 minutes. Needs a C++17 compiler (CXX) and Python 3.9+ (PYTHON). THREADS: threads of the first program (default 4). Lean is checked separately, see lean/README.md.
cd "$(dirname "$0")" || exit 1; T=$(mktemp -d) || exit 1; bad=0
export PYTHONDONTWRITEBYTECODE=1
for p in first second; do "${CXX:-c++}" -O3 -std=c++17 -pthread -o "$T/$p" programs/$p.cpp || exit 1; done
echo "1 1" > "$T/t"; n=2; f=1
while [ $n -le 462 ]; do "$T/first" 21 $n $((f+1)) "$T/t" ${THREADS:-4} 4 > "$T/o"; case $? in 0) ;; 1) f=$((f+1));; *) echo "ERROR n $n"; exit 1;; esac; echo "$n $f" >> "$T/t"; n=$((n+1)); done
cmp "$T/t" data/table_h21.txt && echo "first program: 462 values, f(462) = $f" || bad=1
"$T/first" 21 4 4 "$T/t" 0 4 > "$T/o"; [ $? = 3 ] && echo "first program: zero threads are refused" || bad=1
"$T/second" 21 462 "$T/s" > "$T/o" || bad=1; cut -d' ' -f1,2 "$T/s" | cmp - data/table_h21.txt && echo "second program: the same 462 values" || bad=1
"${PYTHON:-python3}" programs/check_sets.py data/sets_h21.txt || bad=1
"$T/second" 3 42 "$T/s3" > "$T/o" || bad=1; echo "d = 6: n, f(n) = $(tail -1 "$T/s3" | cut -d' ' -f1,2)"
grep -o '[0-9]\+' <(sed -n '/^def table/,/\]/p' lean/KravitzCheck.lean) | tail -n +2 | paste -sd' ' - | cmp - <(cut -d' ' -f2 data/table_h21.txt | paste -sd' ' -) && echo "the table in lean/KravitzCheck.lean is the same" || bad=1
rm -f "$T"/first "$T"/second "$T"/t "$T"/o "$T"/s "$T"/s3; rmdir "$T"; if [ $bad = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi; exit $bad
