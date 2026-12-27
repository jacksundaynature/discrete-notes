"""Replay complete boards, starting with one token per cell."""
from math import ceil
from pathlib import Path

deltas = [(-1, 0), (-1, 1), (0, 1), (1, 0), (1, -1), (0, -1)]
# Read the printed certificates themselves.
paper = Path('paper.md').read_text(encoding='utf-8')
diagram = paper.split('```text\n')[1].split('```')[0].splitlines()
assert diagram[0].split() == ['A0', 'A1', 'A2', 'A3', 'A4', 'A5', 'B']
rows = [row.split() for row in diagram[1:]]
assert len(rows) == 5 and all(len(row) == 7 for row in rows)
tiles = [' '.join(col) for col in zip(*rows)]
middle = tiles.pop()


def place(arrows, diagram, origin, sign=1):
    for i, row in enumerate(diagram.split()):
        for j, ch in enumerate(row):
            if ch in '.-':
                continue
            p = (i if sign == 1 else 4-i, origin + sign*j)
            assert p not in arrows
            if ch == '*':
                arrows[p] = None
            else:
                u, v = deltas[int(ch)]
                arrows[p] = (p[0]+sign*u, p[1]+sign*v)


def replay(arrows):
    mass = dict.fromkeys(arrows, 1)
    pending = {p: q for p, q in arrows.items() if q is not None}
    for p, q in pending.items():
        if q not in arrows or sorted([q[0]-p[0], q[1]-p[1], sum(p)-sum(q)]) != [-1, 0, 1]:
            raise ValueError('bad edge')
    while pending:
        targets = set(pending.values())
        legal = [(p, q) for p, q in pending.items()
                 if p not in targets and 0 < mass[p] <= mass[q]]
        if not legal:
            raise ValueError('stalled')
        for p, q in legal:
            mass[q] += mass.pop(p)
            del pending[p]
    return mass


def board(n):
    end = 12 if n <= 12 else 18
    arrows = {}
    place(arrows, tiles[end-n], 0)
    place(arrows, tiles[0], n-1, -1)
    if end == 18:
        place(arrows, middle, n-13)
    assert set(arrows) == {(i, j) for i in range(5) for j in range(n)}
    result = replay(arrows)
    assert len(result) == ceil(n/6) and sum(result.values()) == 5*n
    assert sorted(result.values()) == [30-5*(end-n)] + [30]*(end//6-1)
    assert all((i+u, j+v) not in result for i, j in result for u, v in deltas)
    print(n, len(result), *sorted(result.values()))


if __name__ == '__main__':
    print('length stacks final-sizes')
    for length in range(7, 19):
        board(length)
    for bad in ('*2', '*55', '*555', '222*', '25'):
        arrows = {}
        place(arrows, bad, 0)
        try:
            replay(arrows)
        except ValueError as exc:
            print('rejected', bad, exc)
        else:
            raise AssertionError(bad)
