#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and sympy (only for check_algebra.py).
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
run() { o=$1; f=$2; shift 2; python3 $P/$f "$@" >> "$O/$o" || { echo "$o failed"; exit 1; }; }
for o in basic family runs one algebra order order_random; do : > "$O/check_$o.txt"; done
for A in "2 12" "3 10" "4 7" "5 5" "6 4" "7 3"; do run check_basic.txt check_basic.py $A; run check_runs.txt check_runs.py $A; done
run check_family.txt check_family.py
for A in "2 8" "3 8" "4 12" "5 6" "6 4" "7 3" "8 2"; do run check_one.txt check_one.py $A; done
run check_algebra.txt check_algebra.py
for A in "3 8" "4 8" "5 5" "6 4" "7 3" "8 2"; do run check_order.txt check_order.py $A; done
run check_order_random.txt check_order_random.py 1 150000
