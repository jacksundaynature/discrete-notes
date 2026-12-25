#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9, a C and a C++17 compiler. A few minutes, one process.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
B=$(mktemp -d) || exit 1
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
${CC:-cc} -O2 -o "$B/types" $P/types.c || exit 1
${CXX:-c++} -std=c++17 -O2 -o "$B/kinks" $P/kinks.cpp || exit 1
run() { o=$1; shift; "$@" > "$O/$o" || { echo "$o failed"; exit 1; }; }
run table.txt python3 $P/table.py
run zhang.txt python3 $P/zhang.py
run types_3_30.txt "$B/types" 3 30
run types_31_45.txt "$B/types" 31 45
run types_46_60.txt "$B/types" 46 60
run types_19_40.txt "$B/types" 59 59 19 40
run schedule_3_20.txt python3 $P/check_schedule.py 3 20
run schedule_21_36.txt python3 $P/check_schedule.py 21 36 nogames
run kinks_3_40.txt "$B/kinks" 3 40 d
run kinks_41_90.txt "$B/kinks" 41 90
run kinks_91_120.txt "$B/kinks" 91 120
rm "$B/types" "$B/kinks"; rmdir "$B"
