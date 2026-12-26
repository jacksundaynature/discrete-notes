#!/bin/bash
# Needs Python 3.9+ (PYTHON, default python3). About two minutes.
cd "$(dirname "$0")" || exit 1
export PYTHONDONTWRITEBYTECODE=1
"${PYTHON:-python3}" programs/check_coning.py
