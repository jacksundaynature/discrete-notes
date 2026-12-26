#!/bin/sh
# usage: sh run_checks.sh OUT [quick]
# OUT: absolute path of a new folder for the outputs. All programs run one after the other. "quick" leaves out the two slow
# steps (building the certificates again, and the numerical samples). Needs python3 (standard library) and a C++17 compiler.
[ -n "$1" ] || { echo "usage: sh run_checks.sh OUT [quick]"; exit 2; }
cd "$(dirname "$0")" || exit 1
here=$(pwd); o=$1; mkdir -p "$o/programs" || exit 1; bad=0
cp programs/*.py programs/*.cpp "$o/programs/" || exit 1
c=${CXX:-c++}
$c -O2 -std=c++17 -o "$o/programs/cut" "$o/programs/cut.cpp" && $c -O2 -std=c++17 -o "$o/programs/fast" "$o/programs/fast.cpp" || { echo "compiler failed"; exit 1; }
run() { # name program args
  n=$1; shift
  python3 -B "$o/programs/$1" $2 $3 $4 > "$o/$n.txt" || { echo "FAILED $n"; bad=1; }
  cmp "$o/$n.txt" "$here/output/$n.txt" || bad=1
}
k=$here/certificates/all.jsonl
cp "$k" "$o/all.jsonl"; k=$o/all.jsonl
run check2 check2.py "$k"
run covering covering.py "$k"
run table_exact table_exact.py "$k"
run formula formula.py "$k"
run tests tests.py "$k"
if [ "$2" != quick ]; then
  rm -f "$o/new1.jsonl"
  run sectors sectors.py 0 7 "$o/new1.jsonl"
  run small small.py 60 "$o/new2.jsonl"
  cat "$o/new1.jsonl" "$o/new2.jsonl" | cmp - "$here/certificates/all.jsonl" || bad=1
  run sector_samples sector_samples.py
fi
[ $bad = 0 ] && echo "ALL OK"
exit $bad
