#!/bin/sh
# Repeats all searches of Section 7 (one process, about an hour) into the folder given as first argument.
set -e
cd "$(dirname "$0")"; OUT="${1:?output folder}"; B="$(mktemp -d)"
for f in flat5 flat6 flat7; do c++ -O2 -std=c++17 -o "$B/$f" $f.cpp; done
mkdir -p "$OUT/search_small/n11_p6" "$OUT/search12/p6" "$OUT/search12/p8_without_lemma"
# at most eleven points: flat5 P E target part parts (fewer than seven points: Lemma 6 leaves only symmetric sets)
for n in 7 8 9 10 11; do for p in 6 7 8 9 10; do
  if [ $p -lt $n ] && [ "$n $p" != "11 6" ]; then "$B/flat5" $p $((n-p)) 3 0 1 > "$OUT/search_small/n${n}_p$p.txt"; fi; done; done
i=0; while [ $i -lt 20 ]; do "$B/flat5" 6 5 3 $i 20 2 > "$OUT/search_small/n11_p6/$i.txt"; i=$((i+1)); done
# twelve points: flat6 P E target centres part parts
"$B/flat5" 11 1 3 0 1 > "$OUT/search12/p11.txt"
"$B/flat5" 10 2 3 0 1 > "$OUT/search12/p10.txt"
"$B/flat5" 9 3 3 0 1 1 > "$OUT/search12/p9.txt"
"$B/flat6" 8 4 3 1 0 1 > "$OUT/search12/p8.txt"
"$B/flat6" 7 5 3 2 0 1 > "$OUT/search12/p7.txt"
i=0; while [ $i -lt 40 ]; do "$B/flat6" 6 6 3 2 $i 40 > "$OUT/search12/p6/$i.txt"; i=$((i+1)); done
"$B/flat7" 6 6 3 3 0 1 > "$OUT/search12/p6_three_centres.txt"
i=0; while [ $i -lt 10 ]; do "$B/flat5" 8 4 3 $i 10 2 > "$OUT/search12/p8_without_lemma/$i.txt"; i=$((i+1)); done
echo "done; compare with: diff -r $OUT data (the folder data/controls is not made here)"
