#!/bin/bash
# Checks for AMR-2026-208 (Python 3 standard library).  "ALL CHECKS PASSED" and exit status 0 only if every step succeeds.
# bash run_checks.sh graphs   also builds the 18 whole graphs with d = 121 again and compares the lines with output/graphs.txt
cd "$(dirname "$0")/programs" || exit 1; export PYTHONDONTWRITEBYTECODE=1; f=0
T=$(mktemp) || exit 1; trap 'rm -f "$T"' EXIT
step(){ echo "== $*"; "$@" > "$T"; r=$?; cat "$T"; [ $r = 0 ] || { echo "FAIL exit $r"; f=1; }; }
want(){ grep -qxF -- "$1" "$T" || { echo "FAIL missing line: $1"; f=1; }; }
step python3 check_cert.py
want 'cells checked 70 failed 0 largest cycle 152 complete R: [6, 7, 8, 9, 11, 13]'
want 'ALL COVERED for d >= 115'
step python3 controls.py; want 'original accepted: True'; want 'ALL CONTROLS OK'
[ "$(grep -c ': rejected |' "$T")" = 9 ] || { echo "FAIL controls"; f=1; }
step python3 formula.py; want 'closed form agrees for 24 <= d < 5000: True'
if [ "$1" = graphs ]; then step python3 graphs.py 121 121 1; want 'graphs checked 18 (R,e) seen 5'
  if cmp -s <(grep ' ok$' "$T") <(grep '^121 ' ../output/graphs.txt); then echo "ok   equal to output/graphs.txt"; else echo "FAIL graphs differ"; f=1; fi; fi
[ $f = 0 ] && echo "ALL CHECKS PASSED"; exit $f
