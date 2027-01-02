#!/bin/bash
# Python 3 (standard library only). Exit status 0 only if every check succeeds. Four processes, no temporary files left.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
t=$(mktemp -d) || exit 1; f=0
for n in positions families symmetry lengths; do (python3 programs/$n.py >"$t/$n" 2>&1; echo "exit $?" >>"$t/$n") & done; wait
for n in positions families symmetry lengths; do
  if [ "$1" = --write ]; then grep -v '^exit ' "$t/$n" >output/$n.txt; fi
  if [ "$(cat "$t/$n")" = "$(cat output/$n.txt; echo 'exit 0')" ]; then echo "ok   $n: same as output/$n.txt"; else echo "FAIL $n"; f=1; fi
done
rm -rf "$t"; [ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"; exit $f
