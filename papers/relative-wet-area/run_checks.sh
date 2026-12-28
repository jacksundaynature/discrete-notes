#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 -B - <<'PY'
import hashlib
from pathlib import Path
from contextlib import redirect_stdout
from io import StringIO
import runpy

for line in Path("SHA256SUMS").read_text().splitlines():
    expected, path = line.split("  ", 1)
    if hashlib.sha256(Path(path).read_bytes()).hexdigest() != expected:
        raise SystemExit("Checksum mismatch in " + path)
print("Checksums verified", flush=True)
out = StringIO()
with redirect_stdout(out):
    runpy.run_path("programs/check.py", run_name="__main__")
print(out.getvalue(), end="")
if out.getvalue().encode() != Path("output/check.txt").read_bytes():
    raise SystemExit("Output mismatch")
print("ALL CHECKS PASSED")
PY
