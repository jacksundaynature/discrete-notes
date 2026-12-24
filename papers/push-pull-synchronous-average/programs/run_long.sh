#!/bin/sh
# The exact computation for the connected graphs with 8 vertices, about three minutes.  Call it in this folder.
# usage: sh run_long.sh OUT      OUT: folder for the output, which is compared with the saved one
set -eu
O=${1:?folder for the output}; mkdir -p "$O"
python3 -B exact.py data/connected_3_8.g6 8 8 > "$O/exact_8.out"
[ "$O" = output ] || cmp "output/exact_8.out" "$O/exact_8.out"
echo "done, no violation"
