#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec python3 -I -B - <<'PY'
from hashlib import sha256
from pathlib import Path
from contextlib import redirect_stdout
from io import StringIO
from runpy import run_path

for line in Path("SHA256SUMS").read_text().splitlines():
    expected, name = line.split("  ", 1)
    if sha256(Path(name).read_bytes()).hexdigest() != expected:
        raise SystemExit("Checksum mismatch for " + name)
for name in ("fibers", "simplex"):
    with redirect_stdout(StringIO()) as stream:
        run_path("programs/" + name + ".py")
    data = stream.getvalue().encode("ascii")
    if data != Path("output", name + ".txt").read_bytes():
        raise SystemExit("Output mismatch for " + name)
    print(data.decode("ascii"), end="")
print("ALL CHECKS PASSED")
PY
