#!/bin/sh
set -e
cd "$(dirname "$0")"
TMP="$(mktemp -d)"
PYTHONDONTWRITEBYTECODE=1 python3 programs/check_qubit.py > "$TMP/check_qubit.txt"
diff output/check_qubit.txt "$TMP/check_qubit.txt"
PYTHONDONTWRITEBYTECODE=1 python3 programs/check_qutrit.py > "$TMP/check_qutrit.txt"
diff output/check_qutrit.txt "$TMP/check_qutrit.txt"
if command -v lean >/dev/null 2>&1; then
  lean lean/QubitSpan.lean > "$TMP/lean.txt"
  cat "$TMP/lean.txt"
else
  echo "lean not found: Lean check skipped"
fi
echo "ALL CHECKS PASSED"
