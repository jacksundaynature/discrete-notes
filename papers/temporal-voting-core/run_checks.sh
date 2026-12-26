#!/bin/sh
# usage: sh run_checks.sh OUT     (OUT: absolute path of a new folder; needs python3, standard library only)
[ -n "$1" ] || { echo "usage: sh run_checks.sh OUT"; exit 2; }
cd "$(dirname "$0")" || exit 1
mkdir -p "$1" || exit 1; bad=0
python3 -B programs/check_core.py 1500 > "$1/check_core.txt" || bad=1
python3 -B programs/check_more.py > "$1/check_more.txt" || bad=1
python3 -B programs/check_perturbed.py > "$1/check_perturbed.txt" || bad=1
for f in check_core check_more check_perturbed; do cmp "$1/$f.txt" "output/$f.txt" || bad=1; done
[ $bad = 0 ] && echo "ALL OK"
exit $bad
