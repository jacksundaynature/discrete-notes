"""Exact memory of Adam in generalized reachability games (Neider, arXiv:2611.38855v1, Definitions 2.2-2.6),
by a SAT encoding in the style of bounded synthesis: memory reads edges, mu(q,e) and nu(u,q).
A game: dict n, k, s, own[v] (0 Eve, 1 Adam), col[v] (bitmask), succ[v] (list)."""
import sys, itertools
import os
if os.environ.get('PYSAT_LIB'): sys.path.insert(0, os.environ['PYSAT_LIB'])   # folder of python-sat, if not installed
from pysat.solvers import Solver
from pysat.card import CardEnc

def eve_region(g):
    n, F = g['n'], 1 << g['k']; full = F - 1
    eve = [[False]*F for _ in range(n)]
    for v in range(n): eve[v][full] = True
    ch = True
    while ch:
        ch = False
        for v in range(n):
            for S in range(F):
                if eve[v][S] or (S & g['col'][v]) != g['col'][v]: continue
                ws = [eve[x][S | g['col'][x]] for x in g['succ'][v]]
                if (any(ws) if g['own'][v] == 0 else all(ws)):
                    eve[v][S] = True; ch = True
    return eve

def adam_wins(g, eve=None):
    eve = eve or eve_region(g); return not eve[g['s']][g['col'][g['s']]]

def wins_with(g, m, eve=None, model=False):
    eve = eve or eve_region(g)
    if eve[g['s']][g['col'][g['s']]]: return False
    n, F = g['n'], 1 << g['k']
    cnt = [0]
    def new():
        cnt[0] += 1; return cnt[0]
    edges = [(u, i, x) for u in range(n) for i, x in enumerate(g['succ'][u])]
    mu = {(q, e, r): new() for q in range(m) for e in range(len(edges)) for r in range(m)}
    choice = [u for u in range(n) if g['own'][u] == 1 and len(g['succ'][u]) > 1]
    nu = {(u, q, i): new() for u in choice for q in range(m) for i in range(len(g['succ'][u]))}
    R = {}
    def r(v, q, S):
        if (v, q, S) not in R: R[(v, q, S)] = new()
        return R[(v, q, S)]
    cl = []
    def exactly_one(lits):
        cl.append(lits)
        for a, b in itertools.combinations(lits, 2): cl.append([-a, -b])
    for q in range(m):
        for e in range(len(edges)): exactly_one([mu[(q, e, rr)] for rr in range(m)])
    for u in choice:
        for q in range(m): exactly_one([nu[(u, q, i)] for i in range(len(g['succ'][u]))])
    cl.append([r(g['s'], 0, g['col'][g['s']])])
    for e, (u, i, x) in enumerate(edges):
        for S in range(F):
            if (S & g['col'][u]) != g['col'][u] or eve[u][S]: continue
            S2 = S | g['col'][x]
            for q in range(m):
                for q2 in range(m):
                    c = [-r(u, q, S), -mu[(q, e, q2)], r(x, q2, S2)]
                    if u in choice: c.insert(1, -nu[(u, q, i)])
                    cl.append(c)
    for (v, q, S), lit in list(R.items()):
        if eve[v][S]: cl.append([-lit])
    with Solver(name='cadical153', bootstrap_with=cl) as sol:
        ok = sol.solve()
        if ok and model:
            md = set(l for l in sol.get_model() if l > 0)
            return {'mu': {(q, edges[e][0], edges[e][2]): rr for (q, e, rr), l in mu.items() if l in md},
                    'nu': {(u, q): g['succ'][u][i] for (u, q, i), l in nu.items() if l in md}}
        return ok

def memory(g, maxm=8):
    eve = eve_region(g)
    if not adam_wins(g, eve): return 0
    for m in range(1, maxm + 1):
        if wins_with(g, m, eve): return m
    return maxm + 1

class B:
    def __init__(s, k): s.k = k; s.id = {}; s.own = []; s.col = []; s.succ = []
    def v(s, name, own=0, c=None):
        if name not in s.id:
            s.id[name] = len(s.own); s.own.append(own); s.col.append(0 if c is None else 1 << c); s.succ.append([])
        return s.id[name]
    def e(s, a, b): s.succ[s.v(a)].append(s.v(b))
    def done(s, start):
        for u in range(len(s.own)):
            if not s.succ[u]: s.succ[u].append(u)
        return {'n': len(s.own), 'k': s.k, 's': s.id[start], 'own': s.own, 'col': s.col, 'succ': s.succ, 'names': {v: k for k, v in s.id.items()}}
