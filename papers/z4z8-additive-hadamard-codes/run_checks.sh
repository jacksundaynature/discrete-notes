#!/bin/bash
# Fast checks (a few minutes). exhaust.py takes about 5 minutes; run it with: python3 exhaust.py
cd "$(dirname "$0")/programs" || exit 1
export PYTHONDONTWRITEBYTECODE=1
python3 example.py
python3 theorem.py
python3 units.py
python3 z8direct.py
python3 equiv16.py
python3 permcheck.py
