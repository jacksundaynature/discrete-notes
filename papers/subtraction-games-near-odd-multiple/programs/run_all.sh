#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and a C compiler.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
B=$(mktemp -d) || exit 1
${CC:-cc} -O2 -o "$B/direct" $P/direct.c || exit 1
python3 $P/check_words.py > "$O/check_words.txt" || { echo "check_words failed"; exit 1; }
python3 $P/check_theorem.py "$B/direct" > "$O/check_theorem.txt" || { echo "check_theorem failed"; exit 1; }
{ for g in "3 7 70" "2 5 49" "10 21 187" "4 11 135" "5 24 300"; do echo "$g: $(python3 $P/formula.py $g) | direct: $(echo $g | "$B/direct")"; done; } > "$O/examples.txt"
rm "$B/direct"; rmdir "$B"
