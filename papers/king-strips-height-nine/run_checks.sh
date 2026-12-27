#!/bin/sh
set -eu
case "$0" in
    */*) cd "${0%/*}" ;;
esac
exec python3 -B - <<'PY'
import hashlib
import io
import runpy
from contextlib import redirect_stdout
from pathlib import Path

files = set()
for line in Path("SHA256SUMS").read_text(encoding="ascii").splitlines():
    digest, name = line.split("  ", 1)
    path = Path(name)
    if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        raise SystemExit("Digest mismatch: " + name)
    files.add(path)
required = {Path(p) for p in ("README.md", "paper.md", "run_checks.sh")}
for directory in ("certs", "programs", "output"):
    required.update(p for p in Path(directory).iterdir() if p.is_file())
if files != required:
    raise SystemExit("Manifest coverage mismatch")
print("SHA256 OK:", len(files), "files")
for name in ("bounds", "replay", "paths", "boards"):
    buf = io.StringIO()
    with redirect_stdout(buf):
        runpy.run_path("programs/" + name + ".py")
    if buf.getvalue().encode("ascii") != Path("output/" + name + ".txt").read_bytes():
        raise SystemExit("Output mismatch: " + name)
    print(name, "OK")
print("ALL CHECKS PASSED")
PY
