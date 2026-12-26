#!/bin/bash
# Python 3, standard library only.  Exit status 0 only if every check prints the expected line.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
python3 programs/check.py > "$T/log" 2>&1
cat "$T/log"; echo ----
want "Theorem 1: 126 games, 76608 sequences of recipients: accuracy exact, every allocation at most max(b,s)/(1-b-s)-EFX"
want "Example: b=1/20, m=12, accuracy 1/2: 32768 sequences, best factor 3/35, below 1/10: True"
want "Control: accuracy 4/5 > 1/2+b with b=1/4 is rejected: True"
want "Theorem 2: 414 games with 32 sequences each: accuracy exact, best factor equal to a"
want "Comparison of the bounds for a = 1/1000, ..., 999/1000: True"
want "ALL OK"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
