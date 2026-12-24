"""Stacks with a sign (Section 2). A state is (v,s): v = tuple of units +1/-1, the top unit first; s = start sign of the last token.
All numbers are exact fractions at one point p=2/7, q=3/5, sqrt(u)=4/3."""
from collections import defaultdict
from fractions import Fraction as F

p, q, h = F(2, 7), F(3, 5), F(4, 3)
t = p * q
u = h * h
theta = {1: p, -1: q}


def token(v, s):
    "a token of sign s passes the stack v; returns what remains and the sign of the token at the end"
    rest, a = [], s
    for c in v:
        if c == -a:
            a = c
        else:
            rest.append(c)
    return tuple(rest), a


def M(f, c0, c1, E):
    "the operator M_{c0 -> c1} on a combination f of states; pushes of 0..E units"
    g = defaultdict(F)
    for (v, s0), x in f.items():
        for s in (1, -1):
            rest, a = token(v, s)
            if a != c1:
                continue
            y = x * (h if s != s0 else 1) / (h if c1 != c0 else 1)
            for e in range(E + 1):
                g[(s,) * e + rest, s] += y * theta[s] ** e
    return g


def add(*terms):
    g = defaultdict(F)
    for c, f in terms:
        for k, x in f.items():
            g[k] += c * x
    return g


def cut(f, S):
    "the part on stacks with at most S units, without zeros"
    return {k: x for k, x in f.items() if len(k[0]) <= S and x}


def Z(c, E):
    return {((c,) * e, c): theta[c] ** e for e in range(E + 1)}


def outputs(f, c, outs, E):
    "apply the operators for the successive outputs outs, after the output c"
    for o in outs:
        f = M(f, c, o, E)
        c = o
    return f
