#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# Needs Python 3 (check_exact.py, check_inequalities.py) and numpy and scipy (the other two). About one minute, one process.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"; F=0
python3 $P/check_exact.py > "$O/check_exact.txt" || { echo "check_exact failed"; F=1; }
python3 $P/check_inequalities.py > "$O/check_inequalities.txt" || { echo "check_inequalities failed"; F=1; }
python3 $P/check_numeric.py > "$O/check_numeric.txt" || { echo "check_numeric failed"; F=1; }
python3 $P/check_near_boundary.py > "$O/check_near_boundary.txt" || { echo "check_near_boundary failed"; F=1; }
exit $F
