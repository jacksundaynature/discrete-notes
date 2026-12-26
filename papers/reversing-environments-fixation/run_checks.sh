#!/bin/bash
# Needs Python 3.9+ and, for symbolic.py, sympy (set PYTHON to choose the interpreter). Exit status 0 only if both programs succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
f=0
for p in check symbolic; do echo "== $p.py"; "${PYTHON:-python3}" "programs/$p.py" || f=1; done
if [ $f = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $f
