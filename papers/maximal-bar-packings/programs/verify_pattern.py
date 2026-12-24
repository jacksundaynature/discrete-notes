#!/usr/bin/env python3
"""Checks the packing of the note: the 81-letter word, the lists of bars, and the 9 x 81 picture.
Standard library only, integers only.  python3 verify_pattern.py  (from any folder)

H, V = cell of a horizontal, vertical bar;  . = empty cell;  C(x, y) = WORD[(x + 36 y) mod 81]."""
import hashlib
import os
import sys

WORD = "HHH..V..V..V..HHH..VVHHH..HHH..V.VV..HHH.VV.V..HHH..HHHVV..HHH..V..V..V..HHHVVVVV"
N, ROW = 81, 36                                  # one step to the right adds 1, the next row adds 36
A = [0, 14, 21, 26, 37, 47, 52, 59, 73]         # left ends of the horizontal bars, modulo 81
B = [5, 8, 20, 42, 64, 76, 79]                  # first cells of the vertical bars, modulo 81
PICTURE = os.path.join(os.path.dirname(os.path.abspath(__file__)), "..", "data", "pattern_9x81.txt")


def check_word(word, step=ROW):
    """list of defects of the packing given by the word and the lists A, B"""
    bad = []
    cells = [((a + i) % N, "H") for a in A for i in range(3)] + [((b + i * step) % N, "V") for b in B for i in range(3)]
    if len({c for c, _ in cells}) != len(cells):
        bad.append("two bars overlap")
    owner = dict(cells)
    if any(word[c] != owner.get(c, ".") for c in range(N)):
        bad.append("the letters do not agree with the bars")
    for name, d in (("horizontal", 1), ("vertical", step)):
        if any(all(word[(c + i * d) % N] == "." for i in range(3)) for c in range(N)):
            bad.append("a %s bar can be added" % name)
    return bad


def check_picture(rows):
    """the same for a doubly periodic picture, without using the word or the lists: every maximal run of H in a row and
    of V in a column must split into threes, and no three consecutive cells are empty.  Returns (defects, bars)."""
    h, w = len(rows), len(rows[0])
    bad, bars = [], 0
    if any(len(r) != w or set(r) - set("HV.") for r in rows):
        return ["shape or letters"], 0
    lines = [("H", r) for r in rows] + [("V", "".join(rows[y][x] for y in range(h))) for x in range(w)]
    for letter, line in lines:
        n = len(line)
        if "..." in line + line[:2]:
            bad.append("an empty triple")
        if set(line) == {letter}:
            runs = [n]
        else:
            k = next(i for i in range(n) if line[i] != letter)          # start the cyclic line outside a run
            runs = [len(r) for r in "".join(c if c == letter else " " for c in line[k:] + line[:k]).split()]
        if any(r % 3 for r in runs):
            bad.append("a run of %s that is not a union of bars" % letter)
        bars += sum(r // 3 for r in runs)
    return bad, bars


def main():
    ok = True

    def report(text, good):
        nonlocal ok
        ok &= bool(good)
        print("%-78s %s" % (text, "ok" if good else "FAILED"))
    report("word: length 81, bars disjoint, letters agree, no bar can be added", len(WORD) == N and not check_word(WORD))
    covered = N - WORD.count(".")
    report("density of the word: %d/81 = 16/27, and 5*%d < 3*81" % (covered, covered), 27 * covered == 16 * N and 5 * covered < 3 * N)
    raw = open(PICTURE, "rb").read()
    rows = raw.decode("ascii").split()
    print("picture: sha256", hashlib.sha256(raw).hexdigest())
    report("picture: 9 rows of 81 letters, row y is the word shifted by 36 y",
           len(rows) == 9 and all(rows[y][x] == WORD[(x + ROW * y) % N] for y in range(9) for x in range(N)))
    bad, bars = check_picture(rows)
    cells = sum(c != "." for r in rows for c in r)
    report("picture: %d bars, %d of 729 cells covered, no bar can be added" % (bars, cells), not bad and 3 * bars == cells == 432)
    # controls: inputs that must be rejected
    n = sum(bool(check_word(WORD[:i] + c + WORD[i + 1:])) for i in range(N) for c in "HV." if c != WORD[i])
    report("control: %d of 162 one-letter changes of the word are rejected" % n, n == 162)
    n = 0
    for y in range(9):
        for x in range(N):
            for c in "HV.":
                if c != rows[y][x]:
                    n += bool(check_picture(rows[:y] + [rows[y][:x] + c + rows[y][x + 1:]] + rows[y + 1:])[0])
    report("control: %d of 1458 one-cell changes of the picture are rejected" % n, n == 1458)
    report("control: the word with vertical step 35 in place of 36 is rejected", check_word(WORD, 35))
    print("ALL OK" if ok else "FAILED")
    return 0 if ok else 1


if __name__ == "__main__":
    sys.exit(main())
