#!/bin/sh
# Runs all programs except simulate.py, one after the other.  Python 3.9 or later, standard library only.  Call it in this folder.
# usage: sh run_all.sh [OUT]      OUT: folder for the outputs, default output (the saved outputs are overwritten)
# If OUT is not output, the results are compared with the saved ones.  Stops with an error if a program fails.
set -eu
O=${1:-output}; mkdir -p "$O"
python3 -B small.py data/connected_3_8.g6 8 > "$O/small.out"      # the table of Section 5, exact, about 30 seconds
python3 -B steps.py data/connected_3_8.g6 > "$O/steps.out"        # tests, with controls inside
python3 -B sets.py > "$O/sets.out"                                # test, with a control inside
echo "all checks passed, all controls inside the programs failed as they should"
if [ "$O" != output ]; then
  d=0; for f in small steps sets; do cmp -s "output/$f.out" "$O/$f.out" || { echo "different from the saved output: $f.out"; d=1; }; done
  [ $d = 0 ] || exit 1
  echo "all outputs are the same as the saved ones"
fi
