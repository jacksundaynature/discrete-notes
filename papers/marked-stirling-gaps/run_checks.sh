#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec python3 -B - <<'PY'
from contextlib import redirect_stdout
from hashlib import sha256
from io import StringIO
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise SystemExit("Enable Python assertions")
for line in Path("SHA256SUMS").read_text().splitlines():
    expected, name = line.split("  ", 1)
    if sha256(Path(name).read_bytes()).hexdigest() != expected:
        raise SystemExit("Checksum mismatch for " + name)
print("Checksums OK")
for name in ("objects", "counts"):
    log = StringIO()
    with redirect_stdout(log):
        run_path("programs/" + name + ".py", run_name="__main__")
    if log.getvalue().encode() != Path("output/" + name + ".txt").read_bytes():
        raise SystemExit("Output mismatch for " + name)
    print(name, "OK")
PY
