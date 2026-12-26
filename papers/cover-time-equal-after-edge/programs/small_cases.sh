#!/bin/sh
# Floating-point searches of Section 4 (about 20 minutes; not needed for the theorems), then the
# exact recomputation of all near-equal cases. "EQ"/"EQW" lines are cases below the tolerance given
# as argument (relative difference), for one start / for the maxima; recheck.py decides equality.
set -e
cd "$(dirname "$0")"
cc -O3 -o graphs8 graphs8.c -lm; cc -O3 -o graphs9 graphs9.c -lm
cc -O3 -o treescan treescan.c -lm; cc -O2 -o pathscan pathscan.c -lm
./graphs8 > output/graphs8.txt
python3 treesgen.py 14 > trees.tmp; ./treescan 1e-6 < trees.tmp > output/near_trees.txt; rm trees.tmp
./pathscan 2 165 1e-7 > output/near_paths.txt
./graphs9 0 1 1e-7 > output/near_graphs9.txt
rm graphs8 graphs9 treescan pathscan
python3 recheck.py > output/recheck.txt
