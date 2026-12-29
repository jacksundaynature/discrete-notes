#!/bin/sh
set -eu
cd "$(dirname "$0")"
exec python3 -B - <<'PY'
from contextlib import redirect_stdout
from difflib import unified_diff
from hashlib import sha256
from io import StringIO
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise SystemExit("Enable Python assertions")
for entry in Path("SHA256SUMS").read_text().splitlines():
    digest, name = entry.split("  ", 1)
    if sha256(Path(name).read_bytes()).hexdigest() != digest:
        raise SystemExit("Checksum failure: " + name)
print("Checksums passed")
for task in ("boundary", "check"):
    out = StringIO()
    with redirect_stdout(out):
        run_path("programs/" + task + ".py", run_name="__main__")
    expected = Path("output/" + task + ".txt").read_text()
    if out.getvalue() != expected:
        print("".join(unified_diff(expected.splitlines(True), out.getvalue().splitlines(True))))
        raise SystemExit("Output mismatch: " + task)
    print(task + " passed")
print("ALL CHECKS PASSED")
PY
