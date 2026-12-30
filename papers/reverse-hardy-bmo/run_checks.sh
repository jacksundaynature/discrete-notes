#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec python3 -B - <<'PY'
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
from pathlib import Path
import runpy

for line in Path("SHA256SUMS").read_text().splitlines():
    digest, name = line.split("  ", 1)
    if sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("Checksum failure: " + name)
print("Checksums passed")
actual = StringIO()
with redirect_stdout(actual):
    runpy.run_path("programs/check.py", run_name="__main__")
print(actual.getvalue(), end="")
if actual.getvalue() != Path("output/check.txt").read_text():
    raise SystemExit("Saved results differ")
print("ALL CHECKS PASSED")
PY
