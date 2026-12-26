#!/bin/bash
# Checks for AMR-2026-198 (Python 3 standard library).  Exit status 0 and "ALL CHECKS PASSED" only if every check below succeeds.
# Optional: GENG=/path/to/geng bash run_checks.sh  also repeats the counts of all connected cubic graphs n=4..18 with cub.cpp (C++17)
# and compares them with output/exhaustive.txt.
set -o pipefail
cd "$(dirname "$0")/programs" || exit 1; export PYTHONDONTWRITEBYTECODE=1; f=0
T=$(mktemp) || exit 1; D=$(mktemp) || exit 1; E=$(mktemp) || exit 1; X=$(mktemp) || exit 1; trap 'rm -f "$T" "$D" "$E" "$X"' EXIT
python3 verify.py ../output/witnesses.txt > "$T"; r=$?; cat "$T"; [ $r = 0 ] || { echo "verify.py exit $r"; f=1; }
want(){ c=$(grep -cxF -- "$2" "$T"); if [ "$c" = "$1" ]; then echo "ok   $c x $2"; else echo "FAIL $c (not $1) x $2"; f=1; fi; }
want 1 'all cubic graphs n 4 labelled 1 DET:LD least size 4 F 3 not attained'
want 1 'all cubic graphs n 4 labelled 1 ERR:LD least size none F 3 not attained'
want 1 'all cubic graphs n 6 labelled 7 DET:LD least size 5 F 4 not attained'
want 1 'all cubic graphs n 6 labelled 7 ERR:LD least size 5 F 5 attained'
want 1 'all cubic graphs n 8 labelled 553 DET:LD least size 6 F 6 attained'
want 1 'all cubic graphs n 8 labelled 553 ERR:LD least size 7 F 6 not attained'
c=$(grep -cE '^witness (DET|ERR) n [0-9]+ ok True control rejected True$' "$T"); [ "$c" = 16 ] && echo "ok   16 witnesses" || { echo "FAIL witnesses $c"; f=1; }
want 1 'witness graphs connected 16 of 16'; want 1 'control: disconnected cubic graph K4+K4 found disconnected True'
want 1 'F identities True True'; want 1 'ALL OK'
# control: one detector of the DET:LD set for n=12 exchanged with a vertex outside it (same size); verify.py must exit 1 and print FAILED
python3 -c "
import sys
for l in open(sys.argv[1]):
    w=l.split()
    if w[0]=='DET' and w[1]=='12':
        m=int(w[3],16);i=min(k for k in range(12) if m>>k&1);j=min(k for k in range(12) if not m>>k&1);w[3]='%x'%(m^(1<<i)^(1<<j))
    print(' '.join(w))" ../output/witnesses.txt > "$D" || f=1
python3 verify.py "$D" > "$E"; r=$?
if [ $r = 1 ] && grep -qx 'FAILED' "$E" && grep -qx 'witness DET n 12 ok False control rejected True' "$E"; then echo "control: damaged witness (DET n=12, one detector exchanged with a non-detector, same size) rejected with exit 1"; else echo "control FAILED: exit $r"; f=1; fi
if [ -n "$GENG" ]; then B=$(mktemp) || exit 1; c++ -O2 -std=c++17 -o "$B" cub.cpp || f=1
  for n in 4 6 8 10 12 14 16 18; do for K in 1 2; do "$GENG" -cq -d3 -D3 $n | "$B" $K | cut -d' ' -f1-9 || f=1; done; done > "$X"; rm -f "$B"; cat "$X"
  if cmp -s "$X" ../output/exhaustive.txt; then echo "ok   counts equal to output/exhaustive.txt"; else echo "FAIL counts differ from output/exhaustive.txt"; f=1; fi; fi
[ $f = 0 ] && echo "ALL CHECKS PASSED"; exit $f
