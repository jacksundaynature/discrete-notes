#!/bin/sh
# The computations for the connected graphs with 8 vertices, between three and four minutes.  Call it in this folder.
# usage: sh run_long.sh OUT      OUT: folder for the output, which is compared with the saved one
set -eu
O=${1:?folder for the output}; mkdir -p "$O"
python3 -B exact.py data/connected_3_8.g6 8 8 > "$O/exact_8.out"
python3 -B losses.py data/connected_3_8.g6 8 8 > "$O/losses_8.out"
[ "$O" = output ] || for f in exact_8 losses_8; do cmp "output/$f.out" "$O/$f.out"; done
echo "done, no violation"
