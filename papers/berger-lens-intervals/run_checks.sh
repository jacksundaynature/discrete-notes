#!/bin/sh
set -eu
cd "$(dirname "$0")"
export OPENBLAS_NUM_THREADS=1 OMP_NUM_THREADS=1 VECLIB_MAXIMUM_THREADS=1
export MKL_NUM_THREADS=1 PYTHONDONTWRITEBYTECODE=1
exec python3 - <<'PY'
import contextlib
import hashlib
import io
from pathlib import Path
import runpy

for row in Path("SHA256SUMS").read_text().splitlines():
    digest, name = row.split("  ", 1)
    if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("Checksum mismatch in " + name)
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    runpy.run_path("programs/check.py", run_name="__main__")
result = buf.getvalue()
print(result, end="")
if result != Path("output/check.txt").read_text():
    raise SystemExit("Output differs from output/check.txt")
print("ALL CHECKS PASSED")
PY
