#!/bin/bash
# Needs Python 3.9+ (standard library only; set PYTHON to choose the interpreter). Exit status 0 only if every assertion holds.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
if "${PYTHON:-python3}" programs/verify.py; then echo "ALL CHECKS PASSED"; else echo "SOME CHECKS FAILED"; exit 1; fi
