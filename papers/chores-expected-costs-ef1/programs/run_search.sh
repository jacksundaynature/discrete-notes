#!/bin/sh
# goods-only attack (about 25 min, one process) and two-agent searches
export OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
run() { nice -n 10 python3 search.py "$@" | cut -c1-2000; }
run 3 4 goods cyc 150 1
run 3 5 goods cyc 180 2
run 3 6 goods cyc 210 3
run 3 4 goods gen 180 4
run 3 5 goods gen 210 5
run 3 7 goods cyc 200 6
run 2 4 goods gen 60 7
run 2 4 chores gen 60 8
run 2 5 goods gen 90 9
run 2 5 chores gen 90 10
run 3 5 chores cyc 30 11
echo DONE
