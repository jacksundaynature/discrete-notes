#!/bin/sh
# Runs all programs except explore.py and simulate.py, with their controls, one after the other.  Python 3.9 or later, standard library only.  Call it in this folder.
# usage: sh run_all.sh [OUT]      OUT: folder for the outputs, default output (the saved outputs are overwritten)
# If OUT is not output, the results are compared with the saved ones.  Stops with an error if a check fails or a control does not fail.
set -eu
O=${1:-output}; mkdir -p "$O"
# Exit status 3 means that a checked statement is false.  A control must end with 3; a crash (another status) does not count.
must_fail() { r=0; "$@" || r=$?; if [ $r != 3 ]; then echo "control ended with status $r, not 3: $*" >&2; exit 1; fi; }
python3 -B bounds.py > "$O/bounds.out"                       # part of the proofs
must_fail python3 -B bounds.py 21/20 > "$O/bounds_control.out"
python3 -B min_degree.py order > "$O/min_degree_order.out"   # part of the proof of Theorem 1.4
python3 -B min_degree.py mean > "$O/min_degree_mean.out"     # part of the proof of Theorem 1.7
: > "$O/min_degree_controls.out"
for a in "order 40 33/500 16/25" "order 39 8/125" "mean 28 9/100 63/100" "mean 27 9/100" "mean 27 87/1000"; do
  must_fail python3 -B min_degree.py $a >> "$O/min_degree_controls.out"
done
python3 -B order_constant.py > "$O/order_constant.out"       # part of the proof of Theorem 1.8
must_fail python3 -B order_constant.py no-leaves > "$O/order_constant_control.out"
python3 -B check_mean.py > "$O/check_mean.out"               # tests, with controls inside
python3 -B check_min_degree.py > "$O/check_min_degree.out"   # tests, with controls inside
python3 -B check_steps.py data/connected_3_8.g6 > "$O/check_steps.out"      # tests, with controls inside
echo "all checks passed, all controls failed as they should"
if [ "$O" != output ]; then
  d=0; for f in bounds bounds_control min_degree_order min_degree_mean min_degree_controls order_constant order_constant_control check_mean check_min_degree check_steps; do cmp -s "output/$f.out" "$O/$f.out" || { echo "different from the saved output: $f.out"; d=1; }; done
  [ $d = 1 ] || echo "all outputs are the same as the saved ones"
fi
