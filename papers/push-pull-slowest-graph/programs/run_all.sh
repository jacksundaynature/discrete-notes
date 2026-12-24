#!/bin/sh
# Runs every program, one after the other.  Needs Python 3.9 or later and a C++17 compiler.  Call it in this folder.
# usage: sh run_all.sh [OUT [BUILD]]
#   OUT    folder for the outputs, default output (the saved outputs are overwritten)
#   BUILD  folder for the compiled programs, default build
# If this folder is read-only, give two folders elsewhere.  If OUT is not output, the results are compared with the saved ones.
# Stops with an error if a check fails, or if a control does not fail.
set -eu
O=${1:-output}; B=${2:-build}; mkdir -p "$O" "$B"
# Exit status 3 means that a checked statement is false.  A control must end with 3; a crash (another status) does not count.
must_fail() { r=0; "$@" || r=$?; if [ $r != 3 ]; then echo "control ended with status $r, not 3: $*" >&2; exit 1; fi; }
G=data/connected_3_8.g6; T=data/trees_9_13.g6
for p in drift loss conjecture; do c++ -std=c++17 -O2 $p.cpp -o "$B/$p"; done

# part of the proofs
python3 -B lemma_exact.py > "$O/lemma_exact.out"
must_fail python3 -B lemma_exact.py 8/25 > "$O/lemma_exact_control.out"
python3 -B check_certificate.py > "$O/check_certificate.out"
must_fail python3 -B check_certificate.py 1/100 > "$O/check_certificate_control.out"

# tests
python3 -B lemma_enumerate.py > "$O/lemma_enumerate.out"
python3 -B tree_check.py > "$O/tree_check.out"
must_fail python3 -B tree_check.py 33/100 > "$O/tree_check_control.out"
"$B/drift" 2 < $G > "$O/drift.out"
"$B/drift" 2 < $T >> "$O/drift.out"
must_fail "$B/drift" 1.95 < $G > "$O/drift_control.out"
"$B/loss" < $G > "$O/loss.out"
"$B/loss" < $T >> "$O/loss.out"
"$B/loss" 0 6000 >> "$O/loss.out"
must_fail "$B/loss" 0.07 6000 > "$O/loss_control.out"
python3 -B charge.py > "$O/charge.out"
"$B/conjecture" < $G > "$O/conjecture.out"
"$B/conjecture" < $T >> "$O/conjecture.out"
must_fail "$B/conjecture" 0.15 < $G > "$O/conjecture_control.out"
python3 -B check_graphs.py 0 8 $G > "$O/check_graphs.out"
python3 -B check_graphs.py 0 13 $T >> "$O/check_graphs.out"
python3 -B check_graphs.py 0 random 1500 >> "$O/check_graphs.out"
must_fail python3 -B check_graphs.py 1/100 8 $G > "$O/check_graphs_control.out"
must_fail python3 -B check_graphs.py 1/100 random 300 >> "$O/check_graphs_control.out"

echo "all checks passed, all controls failed as they should"
if [ "$O" != output ]; then
  d=0; for f in output/*.out; do cmp -s "$f" "$O/${f#output/}" || { echo "different from the saved output: $f"; d=1; }; done
  [ $d = 1 ] || echo "all outputs are the same as the saved ones"
fi
