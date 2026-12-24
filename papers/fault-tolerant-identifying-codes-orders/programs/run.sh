#!/bin/bash
# run.sh KIND d n0 n1 seconds : tries the predicted value for every n, a few seeds
cd "$(dirname "$0")/.."
for ((n=$3;n<=$4;n++)); do ((n*$2%2)) && continue
 s=$(python3 -B -c "import sys;sys.path.insert(0,'programs');from val import f;print(f('$1',$2,$n))"); r=""
 for sd in 1 2 3; do r=$(./programs/sa $1 $2 $n $s $5 $sd); [[ $r == OK* ]] && break; done; echo "$r"; done
