#!/bin/sh
# The long tests of Theorem 5, one after the other, about 20 minutes.  Call it in this folder.
# usage: sh run_degree6.sh OUT      OUT: folder for the outputs, which are compared with the saved ones
set -eu
O=${1:?folder for the outputs}; mkdir -p "$O"
python3 -B degree6_courses.py data/connected_3_8.g6 3 8 > "$O/degree6_courses_3_8.out"
python3 -B degree6_charge.py file data/connected_3_8.g6 3 8 > "$O/degree6_charge_3_8.out"
python3 -B degree6_charge.py random 2 6000 13 3 6 > "$O/degree6_charge_random.out"
# control: maximum degree seven, where the argument fails; the program must end with status 3
r=0; python3 -B degree6_charge.py random 3 1500 13 7 7 > "$O/degree6_charge_random7.out" || r=$?
[ $r = 3 ] || { echo "control ended with status $r, not 3" >&2; exit 1; }
[ "$O" = output ] || for f in courses_3_8 charge_3_8 charge_random charge_random7; do cmp "output/degree6_$f.out" "$O/degree6_$f.out"; done
echo "done, no violation, the control failed as it should"
