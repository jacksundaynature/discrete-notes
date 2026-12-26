#!/bin/sh
# Long runs (each up to about half an hour). Run from this directory.
c++ -std=c++17 -O3 -o ex_unt ex_unt.cpp
for k in 10 11 12 13; do ./ex_unt 13 $k; done          # Theorem 5, q = 13
c++ -std=c++17 -O3 -o conic_dfs2 conic_dfs2.cpp
for k in 10 11 12 13; do ./conic_dfs2 13 $k; done      # Theorem 5, q = 13, second implementation
python3 conic_milp.py 13 1 1500                           # Theorem 5, q = 13, integer program, one exterior point fixed (Lemma 4); stopped at the time limit in our run
python3 conic_milp.py 13 0 1500                           # the same without Lemma 4 (may stop at the time limit)
c++ -std=c++17 -O3 -o ex_unt_sym ex_unt_sym.cpp
./ex_unt_sym 17 17 0 1 1 0; ./ex_unt_sym 17 17 0 1 1 4; ./ex_unt_sym 17 17 0 1 1 8; ./ex_unt_sym 17 17 0 1 3 0   # q = 17, invariant sets only
for q in 13 37 53 61 73 89 97; do python3 orbsearch.py $q $((2*q+1)) dih:$(((q-1)/2)) 300 | grep -v '^SET'; done
for q in 17 29 41; do python3 orbsearch.py $q $((2*q+1)) dih:$(((q-1)/2)) 300 | grep -v '^SET'; done
