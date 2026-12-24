#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs Python 3.9 and a C compiler.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
PYTHONDONTWRITEBYTECODE=1; export PYTHONDONTWRITEBYTECODE
B=$(mktemp -d) || exit 1
${CC:-cc} -O2 -o "$B/direct" $P/direct.c || exit 1
for f in profiles preperiod small_a turns; do
  python3 $P/check_$f.py "$B/direct" > "$O/check_$f.txt" || { echo "check_$f failed"; exit 1; }
done
{ for g in "7 40 290" "7 40 291" "7 40 292" "7 40 293" "7 40 294" "7 40 304" "7 40 307" "7 40 308" "7 40 318" "7 40 319" "7 40 320" "4 17 107" "4 9 54" "1 8 74" "1 4 23"; do echo "$g: $(python3 $P/formula.py $g) | direct l,p: $(echo $g | "$B/direct" | cut -d' ' -f4-)"; done; } > "$O/examples.txt"
rm "$B/direct"; rmdir "$B"
