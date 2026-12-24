#!/bin/sh
# Runs every checker and compares the output with the saved logs. About three minutes. Python 3 without further packages, except where marked.
set -e
cd "$(dirname "$0")"
export PYTHONDONTWRITEBYTECODE=1
same() { if cmp -s - "$1"; then echo "OK $1"; else echo "DIFFERENT $1"; exit 1; fi; }
(cd census && python3 replay_455.py) | same logs/replay_455.log
python3 census1415/replay.py 14 | same logs/replay14.log
python3 census1415/replay.py 15 | same logs/replay15.log
(cd k34 && python3 verify.py k3p3.json k3p18.json k4p16.json) | same logs/k34_verify.log
(cd k34 && python3 check_k34.py) | same logs/check_k34.log
python3 period7/verify7.py --controls | same logs/verify7.log
python3 period12/verify12.py --controls | same logs/verify12.log
python3 period14/verify14.py --controls | same logs/verify14.log
python3 period12/codex/independent12.py | same logs/independent12.log
(cd period14/codex && python3 independent14.py) | same logs/independent14.log
if python3 -c 'import sympy' 2>/dev/null; then
  python3 period7/codex/check_independent.py | same logs/check_independent7.log
else echo "SKIPPED period7/codex/check_independent.py (needs sympy)"; fi
