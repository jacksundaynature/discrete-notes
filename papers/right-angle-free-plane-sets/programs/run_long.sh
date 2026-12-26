#!/bin/sh
# usage: sh run_long.sh outdir   (q = 16, 17 with the second program, q = 23 with the first; about 15 minutes)
P=$(cd "$(dirname "$0")" && pwd); O=$1; mkdir -p "$O"
c++ -std=c++17 -O3 -Wno-empty-body -o "$O/ex3" "$P/ex3.cpp"; c++ -std=c++17 -O3 -Wno-empty-body -o "$O/ex2" "$P/ex2.cpp"
{ for a in "23 -1 24" "23 -2 24" "23 -1 23 1" "23 -2 23 1"; do "$O/ex3" $a; done; } > "$O/exact_q23.txt"
{ for a in "16 1 1 17" "17 3 1 18" "17 1 1 18"; do "$O/ex2" $a; done; } > "$O/second_program_long.txt"
"$O/ex2" 16 1 0 25 > "$O/second_program_w16.txt"
rm -f "$O/ex2" "$O/ex3"
# coset search (8 minutes, stops by time, so the output is not reproducible exactly): coset q type degen m seconds seed, see coset_search.txt
# for right triangles only: coset 32 0 0 0 40 3; coset 64 0 0 0 60 2, see coset_search_w.txt
# q = 25 (about half an hour): for t in -1 -2, r in 0..11: ex3 25 t 26 0 12 r
