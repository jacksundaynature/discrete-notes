#!/bin/sh
set -eu
dir=$1
export LC_ALL=C
for src in transform bounds; do
    "${CXX:-c++}" -std=c++17 -O3 -ffp-contract=off \
        "programs/$src.cpp" -lgmpxx -lgmp -o "$dir/$src"
done
for n in 2 3; do
    last=159
    if [ "$n" = 3 ]; then last=223; fi
    nice -n 15 "$dir/transform" "$n" 0 "$last" <"output/grid$n" >"$dir/cells"
    nice -n 15 "$dir/bounds" "$n" <"$dir/cells" >"$dir/area$n.txt"
    rm "$dir/cells"
done

