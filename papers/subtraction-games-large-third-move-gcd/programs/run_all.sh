#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and a C compiler.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
B=$(mktemp -d) || exit 1
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
${CC:-cc} -O2 -o "$B/xtype" $P/check_xtype.c || exit 1
run() { o=$1; shift; "$@" > "$O/$o" || { echo "$o failed"; exit 1; }; }
run check_plane.txt python3 $P/check_plane.py 3 30
run check_xtype.txt "$B/xtype" 3 110 14
run check_births.txt python3 $P/check_births.py 3 46
run check_labels_3_70.txt python3 $P/check_labels.py 3 70
run check_labels_71_100.txt python3 $P/check_labels.py 71 100
run check_words.txt python3 $P/check_words.py 24 15
run check_powers.txt python3 $P/check_powers.py 3 50
run check_bands.txt python3 $P/check_bands.py 3 40
run check_cover.txt python3 $P/check_cover.py 34
rm "$B/xtype"; rmdir "$B"
