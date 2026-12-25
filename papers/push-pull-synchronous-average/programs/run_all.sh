#!/bin/sh
# Runs all programs of Section 5 except the long ones (run_long.sh, run_degree6.sh), one after the other.  Needs Python 3.9 or later (standard library only).  Call it in this folder.
# usage: sh run_all.sh [OUT]      OUT: folder for the outputs, default output (the saved outputs are overwritten)
# If OUT is not output, the results are compared with the saved ones.  Stops with an error if a check fails or a control does not fail.
set -eu
O=${1:-output}; mkdir -p "$O"; T=$(mktemp -d)
# Exit status 3 means that a checked statement is false.  A control must end with 3; a crash (another status) does not count.
must_fail() { r=0; "$@" || r=$?; if [ $r != 3 ]; then echo "control ended with status $r, not 3: $*" >&2; exit 1; fi; }
python3 -B trees.py 11 > "$T/trees.g6" 2> /dev/null
python3 -B exact.py data/connected_3_8.g6 3 7 > "$O/exact_3_7.out"
must_fail python3 -B exact.py data/connected_3_8.g6 3 7 3/5 > "$O/exact_control.out"
python3 -B local.py 7 7 > "$O/local.out"                             # the other programs have their controls inside
python3 -B region.py 200 > "$O/region.out"
python3 -B treesum.py "$T/trees.g6" > "$O/treesum.out"
python3 -B charge.py > "$O/charge.out"
python3 -B drift.py data/connected_3_8.g6 7 > "$O/drift_7.out"
python3 -B pull_equality.py > "$O/pull_equality.out"
python3 -B states.py 5 300000 > "$O/states.out"                       # Theorem 4; controls inside
python3 -B losses.py data/connected_3_8.g6 3 7 exact > "$O/losses_3_7.out"
python3 -B charge_half.py 2 60000 10 > "$O/charge_half.out"
python3 -B degree6_bounds.py 6 > "$O/degree6_bounds.out"              # Theorem 5
must_fail python3 -B degree6_bounds.py 6 7 > "$O/degree6_bounds_control.out"
python3 -B degree6_local.py 6 > "$O/degree6_local.out"
must_fail python3 -B degree6_local.py 7 > "$O/degree6_local_control.out"
python3 -B degree6_courses.py data/connected_3_8.g6 3 7 > "$O/degree6_courses_3_7.out"
must_fail python3 -B degree6_courses.py data/connected_3_8.g6 3 7 0.47 > "$O/degree6_courses_control.out"
python3 -B degree6_charge.py file data/connected_3_8.g6 3 7 > "$O/degree6_charge_3_7.out"
python3 -B degree6_charge.py tight 6 > "$O/degree6_charge_tight.out"
must_fail python3 -B degree6_charge.py limit 7 > "$O/degree6_charge_limit.out"
python3 -B degree8_chain.py > "$O/degree8_chain.out"                   # Section 6
python3 -B degree8_chain.py 8 34 >> "$O/degree8_chain.out"
python3 -B degree8_chain.py 7 3 >> "$O/degree8_chain.out"
python3 -B degree8_mean.py > "$O/degree8_mean.out"
python3 -B degree8_mean.py test > "$O/degree8_mean_test.out"
must_fail python3 -B degree8_mean.py control > "$O/degree8_mean_control.out"
echo "all checks passed, all controls failed as they should"
if [ "$O" != output ]; then
  d=0; for f in exact_3_7 exact_control local region treesum charge drift_7 pull_equality states losses_3_7 charge_half degree6_bounds degree6_bounds_control degree6_local degree6_local_control degree6_courses_3_7 degree6_courses_control degree6_charge_3_7 degree6_charge_tight degree6_charge_limit degree8_chain degree8_mean degree8_mean_test degree8_mean_control; do cmp -s "output/$f.out" "$O/$f.out" || { echo "different from the saved output: $f.out"; d=1; }; done
  [ $d = 0 ] || exit 1
  echo "all outputs are the same as the saved ones"
fi
