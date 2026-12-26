#!/bin/bash
# Needs Python 3 (standard library only; set PYTHON). Exit status 0 only if all checks succeed.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
if "${PYTHON:-python3}" programs/sieve.py 7 8 && "${PYTHON:-python3}" programs/posets.py 6; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; exit 1; fi
