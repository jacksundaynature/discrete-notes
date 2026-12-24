#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and sympy.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
for f in stacks formula cut recursion inverse states perm rule known; do
  python3 $P/check_$f.py > "$O/check_$f.txt" || { echo "check_$f failed"; exit 1; }
done
