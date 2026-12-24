#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
for f in rowcheck signs positions steps check_formula tables known slope; do
  case $f in rowcheck) set -- 24;; *) set --;; esac
  python3 $P/$f.py "$@" > "$O/$f.txt" || { echo "$f failed"; exit 1; }
done
