#!/bin/bash
# Needs Python 3 with numpy (the exact steps use only the standard library). Exit status 0 only if every check succeeds.
# Works on a copy in a temporary folder. Options: --full (reruns all scans of Section 6, about an hour), --write (replaces files in output/).
cd "$(dirname "$0")" || exit 1
here=$PWD; export PYTHONDONTWRITEBYTECODE=1
full=; write=; for a in "$@"; do [ "$a" = --full ] && full=1; [ "$a" = --write ] && write=1; done
t=$(mktemp -d) || exit 1; trap 'rm -rf "$t"' EXIT
cp -r programs output "$t/" && cd "$t/programs" || exit 1
f=0
cmpfile() { [ "$write" ] && cp "$t/$1" "$here/output/"; if cmp -s "$t/$1" "$here/output/$1"; then echo "ok   $1"; else echo "FAIL $1 differs from output/$1"; f=1; fi; }
python3 identities.py >"$t/identities.txt" || f=1; cmpfile identities.txt
python3 sanity.py . >"$t/sanity.txt" || f=1; cmpfile sanity.txt
python3 triples.py quick >"$t/triangle_triples_quick.txt" || f=1; cmpfile triangle_triples_quick.txt
python3 scan_check.py 2 list 1:1:2:2 1:2:2:2 >"$t/scan_quick.txt" || f=1; cmpfile scan_quick.txt
if [ "$full" ]; then
  python3 triples.py >"$t/triangle_triples.txt"; cmpfile triangle_triples.txt
  python3 scan.py 2 grid >"$t/scan_grid_B2.txt"; cmpfile scan_grid_B2.txt
  python3 scan_check.py 2 random 7 30 >"$t/scan_random_B2.txt"; cmpfile scan_random_B2.txt
  python3 scan_check.py 3 list 1:1:2:2 1:1:3:3 1:1:3/2:3/2 1:2:5:5 1:2:2:2 1:3/2:3:3 1:1:2:3 1:1:2:21/10 >"$t/scan_B3.txt"; cmpfile scan_B3.txt
fi
[ $f = 0 ] && echo "run_checks: ALL CHECKS PASSED"
exit $f
