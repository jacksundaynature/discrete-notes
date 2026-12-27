"""Finite automata on simultaneous low-to-high bits of p, k, t, x."""
from itertools import product
from functools import lru_cache

digits = list(product((0, 1), repeat=4))


def machine(start, accept, step):
    # Enumerate all reachable states. Row zero is always the start.
    states = [start]
    index = {start: 0}
    rows = []
    for s in states:
        row = []
        for d in range(16):
            u = step(s, d)
            if u not in index:
                index[u] = len(states)
                states.append(u)
            row.append(index[u])
        rows.append(tuple(row))
    out = [bool(accept(s)) for s in states]
    # Refine until equal colors have equal successor colors.
    colors = list(map(int, out))
    while True:
        names = {}
        new = []
        representatives = []
        for i, row in enumerate(rows):
            key = (colors[i], tuple(colors[j] for j in row))
            if key not in names:
                names[key] = len(names)
                representatives.append(i)
            new.append(names[key])
        if new == colors:
            return DFA([out[i] for i in representatives],
                       [tuple(new[j] for j in rows[i]) for i in representatives])
        colors = new


class DFA:
    def __init__(self, out, rows):
        self.out, self.rows = out, rows
        self.dead = {i for i, row in enumerate(rows) if not out[i] and row == (i,)*16}

    def __and__(self, other):
        def pair(i, j):
            if i in self.dead or j in other.dead:
                return None
            return i, j

        return machine(pair(0, 0),
                       lambda s: s is not None and self.out[s[0]] and other.out[s[1]],
                       lambda s, d: None if s is None else
                       pair(self.rows[s[0]][d], other.rows[s[1]][d]))

    def __invert__(self):
        return DFA([not b for b in self.out], self.rows)

    def __or__(self, other):
        return ~(~self & ~other)

    def __bool__(self):
        raise TypeError("Use bitwise logic for predicates")

    def at(self, time, state):
        # Substitute two affine forms for t and x. Keep p,k.
        a, b = affine(time), affine(state)
        da, db = increments(a[:4]), increments(b[:4])

        def step(s, d):
            q, u, v = s
            u += da[d]
            v += db[d]
            letter = (d & 12) + 2*(u % 2) + v % 2
            return self.rows[q][letter], u//2, v//2

        def accept(s):
            q, u, v = s
            if u < 0 or v < 0:
                return False
            while u or v:
                q, u, v = step((q, u, v), 0)
            return self.out[q]

        return machine((0, a[4], b[4]), accept, step)


@lru_cache(None)
def increments(coeff):
    return [sum(a*b for a, b in zip(coeff, d)) for d in digits]


class Form(tuple):
    def __add__(self, b):
        return Form(i+j for i, j in zip(self, affine(b)))

    __radd__ = __add__

    def __mul__(self, b):
        return Form(i*b for i in self)

    __rmul__ = __mul__

    def __sub__(self, b):
        return self + (-1)*affine(b)

    def __rsub__(self, b):
        return (-1)*self + b

    def __ge__(self, b):
        return nonnegative(self-b)

    def __lt__(self, b):
        return ~(self >= b)

    def __le__(self, b):
        return nonnegative(affine(b)-self)

    def __gt__(self, b):
        return ~(self <= b)

    def iseq(self, b):
        return (self >= b) & (self <= b)

    def odd(self):
        inc = increments(self[:4])
        return machine(None, lambda s: (self[4] if s is None else s) % 2,
                       lambda s, d: (self[4]+inc[d]) % 2 if s is None else s)


def affine(n):
    if isinstance(n, Form):
        return n
    assert type(n) is int
    return Form((0, 0, 0, 0, n))


@lru_cache(None)
def nonnegative(f):
    inc = increments(f[:4])
    return machine(f[4], lambda q: q >= 0, lambda q, d: (q+inc[d])//2)


p, k, t, x = [Form(int(i == j) for i in range(5)) for j in range(4)]
