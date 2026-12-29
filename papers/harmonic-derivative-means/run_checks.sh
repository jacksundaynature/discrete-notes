#!/bin/sh
set -eu
cd "$(dirname "$0")"
python3 -B - <<'PY'
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
from pathlib import Path
from runpy import run_path

for row in Path("SHA256SUMS").read_text().splitlines():
    digest, name = row.split("  ", 1)
    if sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("checksum mismatch: " + name)
for name in ("prefix", "circles"):
    out = StringIO()
    with redirect_stdout(out):
        run_path("programs/" + name + ".py", run_name="__main__")
    if out.getvalue().encode() != Path("output", name + ".txt").read_bytes():
        raise SystemExit("output mismatch: " + name)
    print(name, "OK")
PY
