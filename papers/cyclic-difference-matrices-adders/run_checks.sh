#!/bin/sh
set -eu
case "$0" in
    */*) cd "${0%/*}" ;;
esac
exec python3 -B - <<'PY'
import contextlib
import hashlib
import io
from pathlib import Path
import runpy

for line in Path("SHA256SUMS").read_text().splitlines():
    digest, name = line.split("  ", 1)
    if hashlib.sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("Checksum mismatch in " + name)
print("SHA256SUMS OK")
for name in ("check", "matrices"):
    stream = io.StringIO()
    with contextlib.redirect_stdout(stream):
        runpy.run_path("programs/" + name + ".py", run_name="__main__")
    expected = Path("output", name + ".txt").read_bytes()
    if stream.getvalue().encode("utf-8") != expected:
        raise SystemExit("Output mismatch in " + name)
    print(name + " OK")
print("ALL CHECKS PASSED")
PY
