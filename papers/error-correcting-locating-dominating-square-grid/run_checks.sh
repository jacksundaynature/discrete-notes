#!/bin/bash
# Checks for AMR-2026-209 (Python 3 standard library). "ALL CHECKS PASSED" and exit status 0 only if every step succeeds.
cd "$(dirname "$0")" || exit 1; export PYTHONDONTWRITEBYTECODE=1; f=0
T=$(mktemp) || exit 1; trap 'rm -f "$T"' EXIT
python3 -I programs/check.py data/certificate.txt > "$T"; r=$?; cat "$T"
[ $r = 0 ] || { echo "FAIL exit $r"; f=1; }
want(){ grep -qxF -- "$1" "$T" || { echo "FAIL missing line: $1"; f=1; }; }
want 'window cells 16 | admissible patterns 5188 | certificate entries 62 | max |value| 1'
want 'max of the left side 2 | patterns with equality 1707'
want 'single changes by +-1 that violate the inequality: 122 of 124'
want 'FAILURES: 0'
want 'max of the left side with the signs of f and g reversed 6'
python3 -I programs/torus.py > "$T"; r=$?; cat "$T"
[ $r = 0 ] || { echo "FAIL exit $r"; f=1; }
cmp -s "$T" output/torus.txt && echo "ok   equal to output/torus.txt" || { echo "FAIL torus results differ"; f=1; }
# the certificate printed in the paper is the one in data/
python3 -I programs/same.py data/certificate.txt paper.md || f=1
[ $f = 0 ] && echo "ALL CHECKS PASSED"; exit $f
