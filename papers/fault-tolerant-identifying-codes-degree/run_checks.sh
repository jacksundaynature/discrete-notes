#!/bin/bash
# standard library only, except attack.py (numpy, scipy)
cd "$(dirname "$0")" || exit 1
export OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
python3 programs/check_extremal.py && python3 programs/check_text.py 12 && python3 programs/structure.py && python3 programs/attack.py 150 && echo "ALL CHECKS PASSED"
