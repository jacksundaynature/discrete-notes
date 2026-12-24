#!/bin/sh
# The 52 formulas for the upper bound P_4(4) <= 19.  usage: sh programs/verify_cases.sh WORKDIR [SOLVER]
# Writes the formulas to WORKDIR, runs the solver (CaDiCaL) on each and checks its LRAT proof with ./lratcheck while it is written
# (through a named pipe; the proofs are not stored).  One line for each formula: name, SHA-256, answer of the solver, answer of the checker.
# The exit status is 0 only if the checker verified the proof of every formula.
W=$1; C=${2:-cadical}; mkdir -p $W
for c in "8 8 3" "8 7 4" "7 7 5" "7 6 6" "8 6 5"; do set -- $c; python3 programs/sat3col_skel.py 3 $1 $2 $3 $W/k$1$2$3.cnf 2>/dev/null; done
{ echo k883; echo k874; echo k775; python3 programs/all_cases.py $W/k766.cnf $W/k865.cnf $W; } > $W/names
[ -p $W/pipe ] || mkfifo $W/pipe
N=0; V=0
while read n; do
  ./lratcheck $W/$n.cnf $W/pipe > $W/$n.check & K=$!
  r=$($C -q --lrat --no-binary $W/$n.cnf $W/pipe < /dev/null | grep '^s '); wait $K
  echo "$n $(shasum -a 256 < $W/$n.cnf | cut -c1-64) solver: $r | checker: $(cat $W/$n.check)"
  N=$((N+1)); case "$(cat $W/$n.check)" in VERIFIED*) V=$((V+1));; esac
done < $W/names
echo "formulas $N, verified $V"
[ $N -eq 52 ] && [ $V -eq $N ]
