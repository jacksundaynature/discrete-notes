#!/bin/sh
# Runs the checkers and compares the output with the saved logs. Python 3, standard library only.
#   sh run_all.sh          everything except codex/replay_sample.py
#   sh run_all.sh --long   also codex/replay_sample.py
set -e
cd "$(dirname "$0")"; D=$(pwd)
export PYTHONDONTWRITEBYTECODE=1
same() { if sed 's/ elapsed [0-9.]*$//' | cmp -s - "$D/logs/$1"; then echo "OK logs/$1"; else echo "DIFFERENT logs/$1"; exit 1; fi; }
python3 onecycle/replay.py 16 | same replay16.log
python3 twocycle/verify16.py | same verify16.log
python3 twocycle/verify16b.py | same verify16b.log
python3 twocycle/control16.py | same control16.log
T=$(mktemp -d); cd "$T"     # Codex's programs write their results into the current folder
python3 "$D/codex/independent.py" all | same independent_all.log
python3 "$D/codex/report_numbers.py" | same certified_numbers.log
python3 "$D/codex/validation.py" | same validation.log
if [ "$1" = "--long" ]; then python3 "$D/codex/replay_sample.py" | same replay_sample.log; fi
