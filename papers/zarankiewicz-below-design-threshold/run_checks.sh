#!/bin/sh
# Plain Python 3, no packages. A few minutes.
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 verify.py && python3 known.py && python3 dgh.py
