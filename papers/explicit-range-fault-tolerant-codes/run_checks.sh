#!/bin/bash
# Python 3 (standard library only).  exit status 0 only if every check prints the expected line.  about 9 minutes, one thread, up to 2.5 GB
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1 PYTHONHASHSEED=0
T=$(mktemp) || exit 1; trap 'rm -f "$T"' EXIT; f=0
want(){ if grep -qF -- "$1" "$T"; then echo "ok   $1"; else echo "FAIL $1"; f=1; fi; }
{ for c in "bbg.py" "conditions.py" "cycles.py" "merge2.py" "traces.py main" "traces.py alternative" "traces.py small"; do echo "== $c"; python3 $c || echo "FAILED $c"; done; } > "$T" 2>&1
cat "$T"; echo ----
grep -q "FAILED" "$T" && f=1
want "sequences checked, 2<=D<=120, 2D-1<=m<2D+200: 6069 failures 0"
want "control, one wrong entry accepted: False"
want "excluded by parity; disagreements with the conditions 0"
want "conditions: failures 0"
want "cycles: failures 0"
want "large main cases 28 failures 0"
want "large alternative cases 28 failures 0"
want "small cases 33 failures 0"
[ $f = 0 ] && echo "ALL CHECKS PASSED"
exit $f
