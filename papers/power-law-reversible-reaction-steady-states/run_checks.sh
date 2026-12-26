#!/bin/bash
# Needs Python 3.9+ with mpmath and numpy (set PYTHON to choose the interpreter). Exit status 0 only if all three programs succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1 OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
f=0
for p in verify random_checks bounds; do echo "== $p.py"; "${PYTHON:-python3}" "programs/$p.py" || f=1; done
if [ $f = 0 ]; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; fi
exit $f
