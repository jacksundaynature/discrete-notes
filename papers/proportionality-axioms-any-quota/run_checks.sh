#!/bin/bash
# Python 3, standard library only.  Exit status 0 only if every check prints the expected line.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
T=$(mktemp -d) || exit 1
trap 'rm -f "$T/log"; rmdir "$T"' EXIT
f=0
want(){ if grep -qxF -- "$1" "$T/log"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
{ python3 programs/fixpoint.py; python3 programs/necessity.py; } > "$T/log" 2>&1
cat "$T/log"; echo ----
want "Hare on the same sizes and 48 nondecreasing quota functions: all four statements hold: True"
if [ "$(grep -c '^Droop .*=PJR+: True, =EJR+: True .*=PJR+: True, =EJR+: True ' "$T/log")" = 13 ]; then echo "ok   Droop, 13 sizes"; else echo "FAIL Droop"; f=1; fi
if grep -q '^control .*largest witnesses=PJR+: False, =EJR+: False' "$T/log"; then echo "ok   control"; else echo "FAIL control"; f=1; fi
want "Part 1: 602 cases (n,k,l,d,notion,axiom), needed in 409, not needed in 193; Theorem 2 agrees: True"
want "Part 2: 809 cases (n,k,l,d,notion): all claimed axioms hold and the notions differ exactly where claimed: True"
want "Corollary: conditions evaluated for Hare and Droop, n,k <= 40: True"
want "Control: difference notion, n=k=2, d=(0,1,2): swap axiom violated with the union: True, with the maximum: False"
want "Control: d=(0,1,0,2): lower quota extension fails for EJR+_d: True"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
