#!/bin/sh
# usage: sh run_all.sh [OUT]   Without OUT: writes output/. With OUT: writes there and compares with output/.
cd "$(dirname "$0")" || exit 1
o=${1:-output}; mkdir -p "$o"; bad=0
for f in check check_cases weight weight_cases triples; do
  python3 -B $f.py > "$o/$f.txt" || { echo "FAILED $f"; bad=1; }
  if [ "$o" != output ]; then cmp "$o/$f.txt" "output/$f.txt" || bad=1; fi
done
[ $bad = 0 ] && echo "ALL OK"; exit $bad
