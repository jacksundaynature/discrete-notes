#!/bin/sh
# Runs all checks. Start it in the folder data: sh ../programs/run_all.sh OUTDIR
# The outputs are written to OUTDIR and can be compared with data/logs.
O=${1:?name of an output folder}; P=../programs; mkdir -p "$O"
[ -x lp ] || clang -O2 -o lp $P/lp.c || cc -O2 -o lp $P/lp.c || exit 1
# Theorem 1 (computations that the proof does not use)
python3 $P/rowcheck.py 24      > "$O/rowcheck.txt"
python3 $P/setcheck.py         > "$O/setcheck.txt"
python3 $P/verify.py 40        > "$O/verify.txt"
python3 $P/machine.py          > "$O/machine.txt"
python3 $P/classify.py         > "$O/classify.txt"
python3 $P/paper_check.py      > "$O/paper_check.txt"
python3 $P/odd_k.py            > "$O/odd_k.txt"
# Theorem 3 (computations that the proof does not use)
python3 $P/unik_check.py       > "$O/unik_check.txt"
python3 $P/unik_lemma.py       > "$O/unik_lemma.txt"
# Theorem 4 (the certificates are part of the proof)
for k in 2 4 6 8 10; do python3 $P/summarize.py $k table > "$O/table_k$k.txt"; done
for k in 2 4 6 8 10; do python3 $P/coversym.py $k --controls; done > "$O/coversym.txt"
for k in 2 4 6 8 10; do python3 $P/check_markers.py $k; done > "$O/check_markers.txt"
for k in 2 4 6 8 10; do python3 $P/replay.py fam_k$k.jsonl "$O/again_k$k.jsonl" $k; cmp "$O/again_k$k.jsonl" fam_k$k.jsonl && echo "k $k: records identical"; rm -f "$O/again_k$k.jsonl"; done > "$O/replay.txt"
for k in 2 4 6 8 10; do python3 $P/famcheck.py $k 34; done > "$O/famcheck.txt"
for k in 2 4 6 8 10; do python3 $P/famctrl.py $k; done > "$O/famctrl.txt"
rm -f "$O/small8.jsonl" "$O/small10.jsonl"
python3 $P/pairs.py "$O/small8.jsonl" 6,48 7,56 8,64 9,72 > /dev/null
python3 $P/pairs.py "$O/small10.jsonl" 5,50 6,60 7,70 8,80 9,90 10,100 11,110 > /dev/null
{ echo "k 8, a = 6..9:"; python3 $P/compare_records.py "$O/small8.jsonl" proof_k8small.jsonl; echo "k 10, a = 5..11:"; python3 $P/compare_records.py "$O/small10.jsonl" proof_k10small.jsonl; } > "$O/small.txt"
rm -f "$O/small8.jsonl" "$O/small10.jsonl"
