#!/bin/bash
# Needs Python 3 (standard library only; set PYTHON to choose the interpreter). Exit status 0 only if all checks succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
f=0
echo "== verify.py 16 6000"; "${PYTHON:-python3}" programs/verify.py 16 6000 || f=1
if [ $f = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $f
