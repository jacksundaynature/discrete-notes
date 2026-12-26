#!/bin/bash
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 rank_formula.py
python3 classes16.py
python3 equiv16.py
python3 permcheck.py
