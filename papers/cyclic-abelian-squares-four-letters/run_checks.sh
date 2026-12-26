#!/bin/bash
# exit status 0 only if every check succeeds.  "quick" leaves out the 8663 words of (B3)
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1; unset PYTHONOPTIMIZE NOENDS; CXX=${CXX:-clang++}; CC=${CC:-/usr/bin/clang}; f=0
mkdir -p build/control || exit 1
"$CXX" -O3 -march=native -std=c++17 -o build/closure programs/closure.cpp && "$CXX" -O3 -march=native -std=c++17 -o build/member programs/member.cpp && "$CC" -O3 -march=native -o build/naive programs/naive.c || exit 1
good(){ echo "ok   $1"; }; bad(){ echo "FAIL $1"; f=1; }
same(){ if [ "$2" = "$(cat "output/$1.txt")" ]; then good "$1: same as output/$1.txt"; else bad "$1"; fi; }
allok(){ n=$(grep -c ' ok$' "output/$1.txt"); m=$(grep -c '' "output/$1.txt"); if [ "$n" = "$2" ] && [ "$m" = "$2" ]; then good "$1: $n words"; else bad "$1"; fi; }
w(){ python3 -I programs/words.py data "$1"; }
o=$(w cover 2>&1) || f=1; same cover "$o"
o=$(w sha256 2>&1) || f=1; same words_sha256 "$o"
for k in base short; do if cmp -s "output/naive_$k.txt" "output/member_$k.txt"; then good "$k: both programs give the same lengths and answers in the same order"; else bad "$k: the two results differ"; fi; done
o=$(python3 -I programs/control.py data/small.txt build/naive 2>&1) || f=1; same control "$o"
o=$(python3 -I programs/keranen.py data/phi0.txt 2>&1) || f=1; same keranen "$o"
o=$(build/closure data 2>&1) || f=1; same closure "$o"
for k in 0 4 7; do
  o=$(build/closure data $k); r=$?
  if [ $r = 1 ] && grep -q '^closure: FAILED' <<< "$o" && grep -q 'outside [1-9]' <<< "$o"; then good "must fail: $(grep '^control' <<< "$o")"; else bad "control of closure, set $k"; fi
done
cp data/t85h.txt build/control/; grep -v '^R 2 0 38 76 0 0 -2 1$' data/dump.txt > build/control/dump.txt
o=$(awk 'length($0)==2001||length($0)==2002' data/base.txt | build/member build/control 0 1)
if [ "$o" = "$(printf '2001 instance2\n2002 instance2')" ]; then good "must fail: member rejects the words of length 2001 and 2002 without the entry R 2 0 38 76"; else bad "control of member"; fi
o=$(w small | build/naive); same naive_small "$o"; allok naive_small 149
o=$(w base | build/naive); same naive_base "$o"; allok naive_base 2672
o=$(w base | build/member data 0 1); same member_base "$o"; allok member_base 2672
if [ "$1" != quick ]; then
  o=$(w short | build/naive); same naive_short "$o"; allok naive_short 8663
  o=$(w short | build/member data 0 1); same member_short "$o"; allok member_short 8663
fi
if [ $f = 0 ]; then if [ "$1" = quick ]; then echo "run_checks quick: ALL CHECKS PASSED (B3 left out)"; else echo "run_checks: ALL CHECKS PASSED"; fi; fi
exit $f
