#!/bin/bash
# C++17 compiler and Python 3 (standard library only).  exit status 0 only if every check succeeds.  one thread
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1; f=0
trap 'rm -f "$T"/check "$T"/cyc "$T"/small "$T"/out; rmdir "$T"' EXIT
for p in check cyc small; do "${CXX:-clang++}" -O3 -std=c++17 -o "$T/$p" "programs/$p.cpp" || exit 1; done
want(){ if grep -qxF -- "$1" "$T/out"; then echo "ok   $1"; else echo "FAIL expected: $1"; cat "$T/out"; f=1; fi; }
echo "certificates"
"$T/check" data/certificates.txt > "$T/out" || f=1; want "accepted 499 rejected 0 distinct residues 499"
[ "$(awk '{print $1}' data/certificates.txt)" = "$(seq 2 500)" ] && echo "ok   residues are 2..500" || { echo "FAIL residues"; f=1; }
if awk 'NF!=4||length($2)!=499||length($3)!=499||length($4)!=$1||$2$3$4~/[^01]/{b=1}END{exit b}' data/certificates.txt; then echo "ok   form of the certificates (499, 499, r; letters 0 and 1)"; else echo "FAIL form of the certificates"; f=1; fi
echo "damaged certificates (control)"
"$T/check" data/damaged.txt > "$T/out" || f=1; want "accepted 1 rejected 59 distinct residues 1"
echo "base words, all periods"
awk '{print $2}' data/base.txt | "$T/cyc" | sort | uniq -c | sed 's/^ *//' > "$T/out"; want "1997 ok ok"
[ "$(awk '{print $1, length($2)}' data/base.txt)" = "$(seq 1 1997 | awk '{print $1, $1}')" ] && echo "ok   lengths are 1..1997" || { echo "FAIL lengths"; f=1; }
echo "base words, Python program"
python3 programs/verify_base.py 1 300 data/base.txt > "$T/out" || f=1; want "range 1 300 failures []"
echo "exhaustive search, length 8"
"$T/small" 4 8 | cut -d' ' -f1-2 > "$T/out"; want "n=8 good=0"
"$T/small" 5 8 | cut -d' ' -f1-2 > "$T/out"; want "n=8 good=64"
echo "direct tests of sigma(w)x and sigma(w)x0"
python3 programs/e2e.py "$T/cyc" data/base.txt data/certificates.txt > "$T/out" || f=1
want "w good -> ok ok : 499"; want "w=000000 -> BAD BAD : 6"
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
