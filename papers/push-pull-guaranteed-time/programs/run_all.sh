#!/bin/sh
# Runs the programs of Sections 6 and 7 except the long computations (run_long.sh) and simulate.py, one after the other.
# Needs Python 3.9 or later (standard library only) and a C++17 compiler (c++, or set CXX).  Call it in this folder.
# usage: sh run_all.sh [OUT]      OUT: folder for the outputs, default output (the saved outputs are overwritten)
# If OUT is not output, the results are compared with the saved ones.  Stops with an error if a check fails or a control does not fail.
set -eu
O=${1:-output}; mkdir -p "$O"
B=$(mktemp -d); ${CXX:-c++} -O2 -std=c++17 -o "$B/sync" sync.cpp
# Exit status 3 means that a checked statement is false.  A control must end with 3; a crash (another status) does not count.
must_fail() { r=0; "$@" || r=$?; if [ $r != 3 ]; then echo "control ended with status $r, not 3: $*" >&2; exit 1; fi; }
python3 -B small.py data/connected_3_8.g6 7 > "$O/small.out"      # controls inside
python3 -B orders.py > "$O/orders.out"                            # controls inside
python3 -B ifra.py data/connected_3_8.g6 6 > "$O/ifra.out"        # controls inside
python3 -B doublestar.py > "$O/doublestar.out"
"$B/sync" data/connected_3_8.g6 8 > "$O/sync8.out"
must_fail "$B/sync" data/connected_3_8.g6 8 0.6 > "$O/sync8_control.out"
echo "all checks passed, all controls failed as they should"
if [ "$O" != output ]; then
  d=0; for f in small orders ifra doublestar sync8 sync8_control; do cmp -s "output/$f.out" "$O/$f.out" || { echo "different from the saved output: $f.out"; d=1; }; done
  [ $d = 0 ] || exit 1
  echo "all outputs are the same as the saved ones"
fi
