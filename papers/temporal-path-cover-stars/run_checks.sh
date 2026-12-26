#!/bin/bash
# Python 3, standard library only.  Exit status 0 only if every check prints the expected line.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
python3 programs/check.py > "$T/log" 2>&1
cat "$T/log"; echo ----
want "Covers from the definitions, 400 stars: mismatches with r+s-M: half-open 0, closed 0"
want "Maximum flow against enumeration, 6000 stars: mismatches 0; sweep: mismatches 0"
want "Control (a = b allowed): the network fails: True"
want "Weights, travel times 0..3, capacities 0..2, 1500 stars: best weight for every number of merges, mismatches 0"
want "Remark 3: the matrix [[1, 1, 0], [0, 1, 1], [1, 0, 1]] has determinant 2"
want "Closed intervals, reserving the common labels, 1000 stars: mismatches 0"
want "Reduction, 162 formulas: mismatches 0, at most 2 labels per arc"
want "One-sided reduction, 534 formulas, 257 unsatisfiable: mismatches 0, single outgoing labels: True"
want "Reduction of Theorem 3, 522 formulas, 251 unsatisfiable: mismatches 0"
want "One label on both sides, closed, 3000 stars: greedy mismatches 0"
want "ALL OK"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
