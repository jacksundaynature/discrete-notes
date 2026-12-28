#!/bin/sh
set -eu
case "$0" in
    */*) cd "${0%/*}" ;;
esac
shasum -a 256 -c SHA256SUMS
exec python3 -B - <<'PY'
from contextlib import redirect_stdout
from io import StringIO
from pathlib import Path
from runpy import run_path

for name in ("certificate", "differences", "graphs", "groups"):
    expected = Path("output", name + ".txt").read_bytes()
    with redirect_stdout(StringIO()) as output:
        run_path("programs/" + name + ".py", run_name="__main__")
    actual = output.getvalue().encode("utf-8")
    if expected != actual:
        raise SystemExit("Output differs for " + name)
    print(name, "matches")
print("ALL CHECKS PASSED")
PY
