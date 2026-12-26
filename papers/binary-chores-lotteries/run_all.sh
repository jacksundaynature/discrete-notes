#!/bin/sh
# Lists, extension search, verification.  About 20 minutes; needs a C++17 compiler and Python 3 with numpy and scipy.
# The certificates are included; "sh run_all.sh certificates" computes them anew into output/ (about one hour).
set -e
cd "$(dirname "$0")/programs"
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1
mkdir -p output
c++ -O2 -std=c++17 -o cover cover.cpp
c++ -O2 -std=c++17 -o enumerate enumerate.cpp
c++ -O2 -std=c++17 -o second second.cpp
for a in "3 1 3" "3 2 2" "4 1 4" "4 2 3" "4 3 2" "5 1 5" "5 2 4" "5 3 3" "5 4 2"; do
  set -- $a; ./cover $1 $2 min $3 > output/minimal_$1_$2_$3.txt; tail -n 1 output/minimal_$1_$2_$3.txt
  ./second $1 $2 $3 > output/second_$1_$2_$3.txt 2> /dev/null
done
python3 compare.py 3_1_3 3_2_2 4_1_4 4_2_3 4_3_2 5_1_5 5_2_4 5_3_3 5_4_2 > output/compare.txt; cat output/compare.txt
for a in "4 1 4" "5 1 5" "5 2 4"; do set -- $a; python3 extend.py $1 $2 $3 output/minimal_$1_$2_$3.txt > output/extend_$1_$2_$3.txt; tail -n 1 output/extend_$1_$2_$3.txt; done
python3 verify.py ../certificates/part1.txt ../certificates/part2.txt > output/verify.txt; cat output/verify.txt
for f in explicit greedy one_rich; do python3 $f.py > output/$f.txt; cat output/$f.txt; done
if [ "$1" = certificates ]; then
  python3 lottery.py output/new_part1.txt 3:1:1 3:1:2 4:1:1 4:1:2 4:1:3 4:2:1 4:2:2 5:1:1 5:1:2 5:1:3 5:2:1 5:2:2 5:2:3 5:2:4 5:3:1 5:3:2 5:1:5
  python3 lottery.py output/new_part2.txt 5:1:4
fi
rm -f cover enumerate second
