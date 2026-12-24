#!/usr/bin/env python3
"""Compares the tables H and W written in TheoremB4.lean with the certificate file.

    python3 check_tables.py [TheoremB4.lean] [certificate_8_17.txt]

The defaults are the Lean file next to this program and ../../data/certificate_8_17.txt.
In the Lean file a 3 x 3 pattern is a number in base 9: its labels row by row, with
0 for '.', 1-4 for 'a'-'d' and 5-8 for 'A'-'D'. The program reads the search trees
tH and tT, turns the keys back into patterns and checks that they are exactly the
lines H and T of the certificate, with the same values. The exit status is 0 only
if both tables agree.
"""
import os
import re
import sys

LABELS = ".abcdABCD"


def tree_entries(text, name):
    m = re.search(r"noncomputable def %s : T := (.*)" % name, text)
    if not m:
        sys.exit("definition %s not found" % name)
    toks = re.findall(r"\(|\)|\.node|\.leaf|-?\d+", m.group(1))
    pos = 0
    out = {}

    def take():
        nonlocal pos
        pos += 1
        return toks[pos - 1]

    def integer():
        t = take()
        if t == "(":
            v = int(take())
            assert take() == ")"
            return v
        return int(t)

    def node():
        t = take()
        if t == ".leaf":
            return
        assert t == "(" and take() == ".node"
        node()
        k = int(take())
        v = integer()
        node()
        assert take() == ")"
        assert k not in out
        out[k] = v

    node()
    assert pos == len(toks)
    return out


def pattern(k):
    s = ""
    for _ in range(9):
        s = LABELS[k % 9] + s
        k //= 9
    assert k == 0
    return s


def main():
    here = os.path.dirname(os.path.abspath(__file__))
    lean = sys.argv[1] if len(sys.argv) > 1 else os.path.join(here, "TheoremB4.lean")
    cert = sys.argv[2] if len(sys.argv) > 2 else os.path.join(here, "..", "..", "data", "certificate_8_17.txt")
    text = open(lean, encoding="utf-8").read()
    want = {"H": {}, "T": {}}
    for line in open(cert, encoding="utf-8"):
        f = line.split()
        if f and f[0] in want:
            want[f[0]][f[1]] = int(f[2])
    ok = True
    for name, tag in (("tH", "H"), ("tT", "T")):
        got = {pattern(k): v for k, v in tree_entries(text, name).items()}
        same = got == want[tag]
        ok = ok and same
        print("%s: %d entries in Lean, %d in the certificate: %s" % (tag, len(got), len(want[tag]), "equal" if same else "DIFFERENT"))
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
