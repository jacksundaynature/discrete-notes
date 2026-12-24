#!/bin/sh
# Runs all programs of Section 5 except the case n = 8 (run_long.sh), one after the other.  Needs Python 3.9 or later (standard library only).  Call it in this folder.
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
echo "all checks passed, all controls failed as they should"
if [ "$O" != output ]; then
  d=0; for f in exact_3_7 exact_control local region treesum charge drift_7 pull_equality; do cmp -s "output/$f.out" "$O/$f.out" || { echo "different from the saved output: $f.out"; d=1; }; done
  [ $d = 0 ] || exit 1
  echo "all outputs are the same as the saved ones"
fi
