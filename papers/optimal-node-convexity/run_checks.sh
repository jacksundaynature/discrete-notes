#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
exec python3 -B - <<'PY'
import contextlib
import io
from pathlib import Path
import runpy
import sys

sys.path.insert(0, 'programs')
for name in ('check', 'controls'):
    out = io.StringIO()
    with contextlib.redirect_stdout(out):
        runpy.run_path('programs/' + name + '.py', run_name='__main__')
    if out.getvalue() != Path('output/' + name + '.txt').read_text():
        raise SystemExit('output mismatch for ' + name)
    print(name, 'matches saved output')
print('ALL CHECKS PASSED')
PY
