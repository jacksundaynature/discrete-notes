#!/bin/bash
# Python 3 (standard library only) and a C++17 compiler.  Exit status 0 only if every program ends with status 0 and prints the expected lines.  One thread.
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
T=$(mktemp) || exit 1; B=$(mktemp) || exit 1; trap 'rm -f "$T" "$B"' EXIT; f=0
{ echo "== small.cpp"; c++ -O2 -std=c++17 -o "$B" small.cpp || echo FAILED
for a in "4 12 6" "4 13 7" "5 14 6" "5 16 8" "5 18 8"; do "$B" $a || echo FAILED; done
for c in "det.py 4 5 130" "det.py 6 24 80" "det.py 36 36 80" "graphs.py" "d9.py" "controls.py" "cover.py" "compose.py" "errcyc.py 41 42 43 46" "bbg.py" "verify_blocks.py" "ic.py DET:IC 60" "ic.py ERR:IC 60" "finite.py 4 40"; do echo "== $c"; python3 $c || echo "FAILED $c"; done; } > "$T" 2>&1
cat "$T"; echo ----
want(){ c=$(grep -cE -- "$2" "$T"); if [ "$c" = "$1" ]; then echo "ok   $c x $2"; else echo "FAIL $c (not $1) x $2"; f=1; fi; }
want 0 'FAILED|Error|Traceback'
want 1 '^DET:LD d 4 n 12 s 6: none'; want 1 '^DET:LD d 4 n 13 s 7: exists'; want 1 '^DET:LD d 5 n 14 s 6: none'; want 1 '^DET:LD d 5 n 16 s 8: exists'; want 1 '^DET:LD d 5 n 18 s 8: exists'
want 21 '^d [0-9]+ n .* bad \[\] 0 control rejected True$'; want 1 '^d 4 n .*\(13, 7, 3, .* 1 control rejected True$'
want 1 '^DET:LD witnesses of small.cpp \[\(True, True\), \(True, True\), \(True, True\)\]$'; want 12 'whole graphs .* failures \[\]$'
want 1 '^ERR:LD d 9 n 52 .* True$'; want 1 '^controls 5 of 5 rejected$'; want 1 '^bases 117 cover ok$'; want 1 '^compositions 105 failed \[\] .* possible: 79$'
want 4 "results \{'ok': [0-9]+\} .* control: traces$"; want 1 '^sequences checked, .* failures 0$'
want 1 '^blocks DET:IC types 60 ok 60 controls rejected 60$'; want 1 '^blocks ERR:IC types 51 ok 51 controls rejected 51$'; want 8 "cases 60 .* results \{'ok': 60\} control separated$"
want 37 '^ERR:LD d [0-9]+ s .* missing \[\]$'
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
