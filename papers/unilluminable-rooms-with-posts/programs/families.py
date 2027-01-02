#!/usr/bin/env python3
"""Checks the two families of rooms of Sections 4 and 6, the rooms of Table 1 and the staircase bound, with exact integers.
It shares no code with the C++ programs.  Usage: families.py"""
import os
import re

def typ(x, y): return 'A' if x % 2 == 0 == y % 2 else 'B' if x % 2 == 1 == y % 2 else 'C'

def room(P, square=False):
    """Number of sides, sources, posts of the room with vertex list P; raises AssertionError if P is not a room."""
    n = len(P); boundary = []
    for i, p in enumerate(P):
        q, r = P[(i + 1) % n], P[(i + 2) % n]
        dx, dy = q[0] - p[0], q[1] - p[1]; L = max(abs(dx), abs(dy))
        assert L and (dx == 0 or dy == 0 or (abs(dx) == abs(dy) and not square)), 'direction'
        if dx and dy: assert typ(*p) != 'C', 'edge of the tiling'
        assert dx * (r[1] - q[1]) != dy * (r[0] - q[0]), 'no corner'
        for t in range(L):
            z = (p[0] + t * dx // L, p[1] + t * dy // L); boundary.append(z)
            assert t == 0 or typ(*z) == 'A', 'flat B or C'
    # all sides consist of edges of the tiling, and two edges of a tiling meet only in lattice points
    assert len(set(boundary)) == len(boundary), 'not simple'
    on = set(boundary); M = k = 0
    for x in range(min(p[0] for p in P), max(p[0] for p in P) + 1):
        for y in range(min(p[1] for p in P), max(p[1] for p in P) + 1):
            if (x, y) in on: continue
            w = 0  # winding number by crossings of the ray to the right
            for (a, b), (c, d) in zip(P, P[1:] + P[:1]):
                side = (c - a) * (y - b) - (d - b) * (x - a)
                if b <= y < d and side > 0: w += 1
                if d <= y < b and side < 0: w -= 1
            assert abs(w) <= 1
            if w: M, k = M + (typ(x, y) == 'A'), k + (typ(x, y) != 'A')
    return n, M, k

def zigzag(a, b):
    assert a % 2 == b % 2 == 0
    P = [(2 * i - 1, -3 if i % 2 == 0 else -1) for i in range(a + 1)]
    P += [(2 * a + 1 if i % 2 == 0 else 2 * a - 1, 2 * i - 1) for i in range(b + 1)]
    P += [(2 * i - 1, 2 * b + 1 if i % 2 == 0 else 2 * b - 1) for i in range(a, -1, -1)]
    P += [(-3 if i % 2 == 0 else -1, 2 * i - 1) for i in range(b, -1, -1)]
    return P

def staircase(j, k):
    q = [[(1, 0), (0, 2), (1, 0), (0, 1), (2, 0), (0, 1)]]
    q += [[(-x, y) for x, y in q[0]], [(-x, -y) for x, y in q[0]], [(x, -y) for x, y in q[0]]]
    P = [(1, 1)]
    for i, r in enumerate((j, k, j, k)):
        for d in q[i] * r: P.append((P[-1][0] + d[0], P[-1][1] + d[1]))
    assert P.pop() == P[0]
    return P

def table_rooms():
    text = open(os.path.join(os.path.dirname(os.path.abspath(__file__)), '..', 'paper.md')).read()
    for line in text.split('\n'):
        m = re.match(r'\| (\d+) \| (\d+) \| .*\| `((?:\(-?\d+,-?\d+\))+)` \|', line)
        if m:
            P = [tuple(map(int, v.split(','))) for v in re.findall(r'\((.*?)\)', m[3])]
            yield int(m[1]), int(m[2]), P

if __name__ == '__main__':
    c = 0
    for a in range(2, 21, 2):
        for b in range(2, 21, 2):
            assert room(zigzag(a, b)) == (2 * (a + b) + 4, a * b, 3 * a * b + 2 * a + 2 * b + 5); c += 1
    print('zigzag rooms Z(a,b), a and b even, 2 to 20:', c, 'rooms have 2(a+b)+4 sides, ab sources, 3ab+2a+2b+5 posts')
    c = 0
    for j in range(1, 6):
        for k in range(1, 6):
            n, M, p = room(staircase(j, k), True); assert (n, M) == (12 * (j + k), 8 * j * k - 2 * (j + k)); c += 1
    print('staircase rooms D(j,k), 1 to 5:', c, 'rooms have 12(j+k) sides and 8jk-2(j+k) sources')
    c = 0
    for n, k, P in table_rooms():
        square = all(p[0] == q[0] or p[1] == q[1] for p, q in zip(P, P[1:] + P[:1]))
        r = room(P, square); assert r == (n, 2, k), (r, n, k); c += 1
        print(f'table: {n} sides, {k} posts, two sources{" (square tiling)" if square else ""}: ok')
    print(c, 'rooms of the tables checked')
