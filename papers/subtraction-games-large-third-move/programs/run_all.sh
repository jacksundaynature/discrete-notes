#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and a C compiler. About two minutes.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
B=$(mktemp -d) || exit 1
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
${CC:-cc} -O2 -o "$B/direct" $P/direct.c || exit 1
run() { o=$1; shift; python3 "$@" > "$O/$o" || { echo "$o failed"; exit 1; }; }
run check_times.txt $P/check_times.py
run steps_3_24.txt $P/check_steps.py "$B/direct" 3 24
run steps_25_34.txt $P/check_steps.py "$B/direct" 25 34
run steps_35_40.txt $P/check_steps.py "$B/direct" 35 40
run steps_total.txt $P/total.py "$O/steps_3_24.txt" "$O/steps_25_34.txt" "$O/steps_35_40.txt"
run check_periods.txt $P/check_periods.py "$B/direct" 34 18
run check_symmetry.txt $P/check_symmetry.py "$B/direct" 34
run check_random.txt $P/check_random.py "$B/direct" 4000
rm "$B/direct"; rmdir "$B"
