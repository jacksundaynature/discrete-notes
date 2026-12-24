#!/bin/bash
# Python 3, standard library only.  exit status 0 only if all checks pass
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 programs/ident.py 3000 && python3 programs/small.py && python3 programs/check.py && python3 programs/construct.py 5 2 && echo "ALL CHECKS PASSED"
