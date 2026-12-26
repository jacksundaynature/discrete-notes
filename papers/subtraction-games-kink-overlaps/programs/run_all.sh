#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs. Needs a C++17 compiler. Less than a minute, one process.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
B=$(mktemp -d) || exit 1
${CXX:-c++} -std=c++17 -O2 -o "$B/words" $P/words.cpp || exit 1
F=0
for r in "3 80" "81 120" "121 140" "141 160"; do
  o=words_$(echo $r | tr ' ' _).txt
  "$B/words" $r > "$O/$o" || { echo "$o failed"; F=1; }
done
rm "$B/words"; rmdir "$B"; exit $F
