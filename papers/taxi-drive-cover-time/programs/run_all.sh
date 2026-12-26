#!/bin/sh
# usage: sh run_all.sh [OUT]   Without OUT: writes output/. With OUT (absolute path): writes there and compares with output/.
cd "$(dirname "$0")" || exit 1
OMP_NUM_THREADS=1; VECLIB_MAXIMUM_THREADS=1; export OMP_NUM_THREADS VECLIB_MAXIMUM_THREADS
o=${1:-output}; mkdir -p "$o"; bad=0
for f in taxi path_var min_check max_check ring_exact ring; do
  python3 -B $f.py > "$o/$f.txt" || { echo "FAILED $f"; bad=1; }
  if [ "$o" != output ]; then cmp "$o/$f.txt" "output/$f.txt" || bad=1; fi
done
[ $bad = 0 ] && echo "ALL OK"; exit $bad
