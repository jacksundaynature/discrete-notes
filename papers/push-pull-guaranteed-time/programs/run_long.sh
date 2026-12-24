#!/bin/sh
# The computations of Section 6 for n = 9 (about 27 minutes, 200 MB of memory, a temporary file of 30 MB) and for trees with up to 14 vertices (about 3 minutes).
# usage: sh run_long.sh OUT       writes OUT/sync9.out and OUT/trees14.out; compare them with the files in output/
set -eu
O=$1; mkdir -p "$O"; B=$(mktemp -d); ${CXX:-c++} -O2 -std=c++17 -o "$B/sync" sync.cpp
python3 -B trees.py 14 > "$B/trees.g6" 2> /dev/null
"$B/sync" "$B/trees.g6" 14 > "$O/trees14.out"
python3 -B extend.py data/connected_3_8.g6 8 > "$B/ext9.g6"
"$B/sync" "$B/ext9.g6" 9 > "$O/sync9.out"
