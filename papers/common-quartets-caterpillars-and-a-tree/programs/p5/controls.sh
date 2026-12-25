#!/bin/sh
# The controls with real configurations, from the folder of the paper.   usage: controls.sh OUTDIR     needs CAD, GUARD and WORK as in cases.py
# OUTDIR gets control_half.txt, control_cases.txt and control_alltypes.txt; exit status 0 only if every answer is the expected one
O=$1; P=programs/p5; C=data/p5/conf; mkdir -p $O; set -e
{ python3 $P/control_half.py $CAD $WORK 6,8,9,10,11,13 8,10,11 0 3 data/config18.txt; python3 $P/control_half.py $CAD $WORK 16,20,23 16,17,20 16 4; } > $O/control_half.txt
for p in cases alltypes; do { python3 $P/control_$p.py 13 10 9 $C/13_10_9.txt 13,16,19 13,16,19 13,19 13,19
python3 $P/control_$p.py 11 10 10 $C/11_10_10.txt 12,15,16,19 12,15,16,19 12,19 12,19
python3 $P/control_$p.py 16 8 8 $C/16_8_8.txt 13,16,19 13,16,19 13,19 13,19; } > $O/control_$p.txt; done
