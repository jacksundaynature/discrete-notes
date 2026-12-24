#!/bin/sh
# Proposition 11: compiles check_fixed_b.cpp into a temporary folder and checks the seven certificates. Exit status 1 if one of them fails.
cd "$(dirname "$0")" || exit 1
d=$(mktemp -d) || exit 1
trap 'rm -f "$d/check_fixed_b"; rmdir "$d"' EXIT
c++ -O2 -std=c++17 -o "$d/check_fixed_b" check_fixed_b.cpp || exit 1
rc=0
for z in "4 9 24" "4 24 28" "5 26 50" "5 50 60" "6 30 90" "7 35 105" "8 40 120"; do
  set -- $z; echo "== certificate_fixed_b$1_$2_$3"; "$d/check_fixed_b" "../data/certificate_fixed_b$1_$2_$3.txt" $1 $2 $3 || rc=1
done
exit $rc
