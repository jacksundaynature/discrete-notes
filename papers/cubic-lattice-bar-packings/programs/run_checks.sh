#!/bin/bash
# runs the four checks and writes their output to output/ ; exit status 0 only if all succeed
cd "$(dirname "$0")"; mkdir -p output; bad=0
run() { out=$1; shift; python3 "$@" > "output/$out.out"; s=$?; echo "$out: exit status $s"; [ $s -eq 0 ] || bad=1; }
run check_packings check_packings.py ../data/bars3d_m3.txt ../data/bars3d_m4.txt ../data/bars3d_m5.txt ../data/bars3d_m6.txt
run check_family check_family.py ../data/family.json
run check_inequalities check_inequalities.py ../data/low_density_packings.json
run check_inequalities_random check_inequalities_random.py
exit $bad
