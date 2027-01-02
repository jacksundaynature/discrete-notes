#!/bin/bash
# Needs Python 3 with numpy, scipy and clarabel 0.11. Exit status 0 only if every check succeeds. Writes only to a temporary folder.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0 OMP_NUM_THREADS=1
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
f=0; p=()
run() { "$@" & p+=($!); }
run python3 programs/check_identities.py >"$t/identities.txt" 2>&1
run python3 programs/compare.py 64 2.0586 1 0.9 0.8 >"$t/c1" 2>&1
run python3 programs/compare.py 64 2.0586 0.6 0.4 0.2 >"$t/c2" 2>&1
run python3 programs/compare.py 64 2.0586 0.1 0.05 0.02 >"$t/c3" 2>&1
run python3 programs/compare.py 64 2.0586 0.01 0.005 0.001 >"$t/c4" 2>&1
for i in "${p[@]}"; do wait $i || f=1; done; p=()
run python3 programs/planar.py 4 64 90 128 >"$t/p1" 2>&1
run python3 programs/planar.py 8 64 90 128 >"$t/p2" 2>&1
for i in "${p[@]}"; do wait $i || f=1; done
(echo "beta | lower and upper bound for x(beta) | lower/beta^2 | gamma from the upper and the lower bound | formula (6.1) | status"; cat "$t"/c[1-4]) >"$t/bounds.txt"
cat "$t/p1" "$t/p2" >"$t/planar.txt"
for x in identities bounds planar; do
  [ "$1" = --write ] && cp "$t/$x.txt" output/
  if cmp -s "$t/$x.txt" "output/$x.txt"; then echo "ok   $x: same as output/$x.txt"; else echo "FAIL $x differs from output/$x.txt"; diff "$t/$x.txt" "output/$x.txt"; f=1; fi
done
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
