#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec python3 -B - <<'PY'
from pathlib import Path
import hashlib
import subprocess
import sys

paths = set()
for entry in Path("SHA256SUMS").read_text().splitlines():
    digest, filename = entry.split("  ", 1)
    path = Path(filename)
    if hashlib.sha256(path.read_bytes()).hexdigest() != digest:
        raise SystemExit("checksum mismatch: " + filename)
    paths.add(path)
expected = {Path("README.md"), Path("paper.md"), Path("run_checks.sh")}
for stem in ("bounds", "columns", "graphs", "phases"):
    program = Path("programs") / (stem + ".py")
    saved = Path("output") / (stem + ".txt")
    expected.update([program, saved])
    if not {program, saved} <= paths:
        raise SystemExit("missing checksum: " + stem)
    result = subprocess.check_output([sys.executable, "-B", str(program)])
    if result != saved.read_bytes():
        raise SystemExit("output mismatch: " + stem)
    print(stem, "OK", flush=True)
if paths != expected:
    raise SystemExit("incorrect manifest file set")
print("ALL CHECKS PASSED")
PY
