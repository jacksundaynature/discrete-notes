#!/bin/bash
# Needs Python 3 with numpy. Exit status 0 only if every check succeeds. Writes only to a temporary folder.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
f=0; p=()
for x in check_upper check_lower random_problems; do python3 programs/$x.py >"$t/$x.txt" 2>&1 & p+=($!); done
for i in "${p[@]}"; do wait $i || f=1; done
for x in check_upper check_lower random_problems; do
  [ "$1" = --write ] && cp "$t/$x.txt" output/
  if cmp -s "$t/$x.txt" "output/$x.txt"; then echo "ok   $x: same as output/$x.txt"; else echo "FAIL $x differs from output/$x.txt"; f=1; fi
done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
