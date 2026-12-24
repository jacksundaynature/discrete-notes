#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and a C compiler.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
B=$(mktemp -d) || exit 1
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
${CC:-cc} -O2 -o "$B/direct" $P/direct.c || exit 1
python3 $P/check_supplement_words.py > "$O/check_supplement_words.txt" || { echo "check_supplement_words failed"; exit 1; }
python3 $P/check_direct.py "$B/direct" > "$O/check_direct.txt" || { echo "check_direct failed"; exit 1; }
{ for g in "3 11 111" "7 24 340" "7 24 526" "7 11 105"; do echo "$g: $(python3 $P/formula.py $g) | direct: $(echo $g | "$B/direct")"; done; } > "$O/examples.txt"
rm "$B/direct"; rmdir "$B"
