#!/bin/sh
set -eu
cd "$(dirname "$0")"
shasum -a 256 -c SHA256SUMS
python3 -I -B - <<'PY'
from contextlib import redirect_stdout
from difflib import unified_diff
from io import StringIO
from pathlib import Path
from runpy import run_path

if not __debug__:
    raise SystemExit("Assertions must be active")
for name in ("geometry", "disk"):
    stream = StringIO()
    with redirect_stdout(stream):
        run_path("programs/" + name + ".py", run_name="__main__")
    expected = Path("output", name + ".txt").read_text().splitlines(True)
    actual = stream.getvalue().splitlines(True)
    if actual != expected:
        raise SystemExit("".join(unified_diff(expected, actual, "saved", "computed")))
    print(name + " matches saved output")
print("ALL CHECKS PASSED")
PY
