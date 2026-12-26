#!/bin/bash
# Needs Python 3.9+ (standard library only; set PYTHON to choose the interpreter). Exit status 0 only if every assertion holds.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
for f in check check_strict check_unique; do
  echo "== $f.py"
  "${PYTHON:-python3}" programs/$f.py || { echo "SOME CHECKS FAILED"; exit 1; }
done
echo "ALL CHECKS PASSED"
