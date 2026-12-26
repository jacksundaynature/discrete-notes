#!/bin/sh
# Short checks (a few minutes in total). Run from this directory: sh run_all.sh
set -e
c++ -std=c++17 -O3 -o ex_unt ex_unt.cpp
c++ -std=c++17 -O3 -o stab stab.cpp
echo "== Theorem 1 against direct counting, and Theorem 3 (criterion) =="
for q in 13 17 29; do python3 shape3.py $q brute; done
for q in 37 41 53 61 73 89 97 101 109 113 137 149; do python3 shape3.py $q; done
python3 shape3pp.py 9 brute; python3 shape3pp.py 25 brute
for q in 49 81 121 125; do python3 shape3pp.py $q; done
echo "== explicit sets =="
python3 mkex.py
python3 chk.py examples.txt
for q in 13 17 29 41; do grep "^$q " examples.txt | cut -d' ' -f2- | ./stab $q; done
python3 chk49.py
echo "== Theorem 5, small cases and controls =="
./ex_unt 5 5; ./ex_unt 5 6; ./ex_unt 7 6; ./ex_unt 7 7; ./ex_unt 11 11; ./ex_unt 9 8; ./ex_unt 9 9; ./ex_unt 9 10
for q in 5 7 9 11; do python3 conic_milp.py $q 0 600; done
echo "== q = 5 (all subsets) and the q = 9 example of ANS-910 =="
c++ -std=c++17 -O3 -o all5 all5.cpp
./all5 11; ./all5 10; ./all5 12
python3 chk9.py
