#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and a C compiler.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
B=$(mktemp -d) || exit 1
${CC:-cc} -O2 -o "$B/direct" $P/direct.c || exit 1
for f in recurrence words turns late packets bound preperiod period threshold; do
  python3 $P/check_$f.py "$B/direct" > "$O/check_$f.txt" || { echo "check_$f failed"; exit 1; }
done
{ for g in "7 40 242" "7 40 243" "7 40 244" "7 40 257" "7 40 258" "7 40 259" "7 40 260" "7 40 273" "7 40 274" "7 40 275" "5 28 181" "7 32 215" "3 7 189"; do echo "$g: $(python3 $P/formula.py $g) | direct l,p: $(echo $g | "$B/direct" | cut -d' ' -f4-)"; done; } > "$O/examples.txt"
rm "$B/direct"; rmdir "$B"
