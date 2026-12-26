"""Own implementation: temporal-span bin packing (cost = sum over bins of 1 + span).
Items: tuples (size, arrival), integer size with capacity CAP.  Cost is exact integer arithmetic
(times are integers, a bin costs 1*SCALE + span) -- here we keep time scale explicit: UNIT = cost of a bin.
"""
import itertools, random, sys
from fractions import Fraction

CAP = 12          # bin capacity (sizes are integers 1..CAP)
UNIT = 1          # setup cost of a bin, in the same integer time units as arrivals; set via set_unit

def set_unit(u):
    global UNIT; UNIT = u

def bin_cost(items):
    ts = [a for _, a in items]
    return UNIT + max(ts) - min(ts)

def part_cost(parts):
    return sum(bin_cost(b) for b in parts if b)

def partitions(n):
    """restricted growth strings -> list of blocks of indices"""
    def rec(i, cur, m):
        if i == n:
            yield [list(b) for b in cur]; return
        for k in range(m + 1):
            if k == m: cur.append([i])
            else: cur[k].append(i)
            yield from rec(i + 1, cur, max(m, k + 1))
            if k == m: cur.pop()
            else: cur[k].pop()
    yield from rec(0, [], 0)

def feasible(items, block):
    return sum(items[i][0] for i in block) <= CAP

def opt_bruteforce(items):
    """exact optimum over all set partitions (n <= 9)"""
    n = len(items); best = None; bp = None
    for P in partitions(n):
        if all(feasible(items, b) for b in P):
            c = sum(bin_cost([items[i] for i in b]) for b in P)
            if best is None or c < best: best, bp = c, P
    return best, bp

def next_fit(items):
    """chronological Next-Fit on items sorted by (arrival, index); returns list of bins (lists of items)"""
    srt = sorted(items, key=lambda x: x[1])  # stable
    bins = []; cur = []; load = 0
    for it in srt:
        if cur and load + it[0] > CAP:
            bins.append(cur); cur = []; load = 0
        cur.append(it); load += it[0]
    if cur: bins.append(cur)
    return bins

def greedy_fractional(smalls, bins_iv, rem, rule='edf'):
    """smalls: list of (size,arrival) in chronological order (indices into original given).
    bins_iv: list of (l,r); rem: remaining capacity per bin.  Returns (ok, assignment dict idx->set(bins), split idx set)"""
    rem = list(rem); assign = {}; split = set()
    for idx, (sz, a) in smalls:
        vol = sz; used = set()
        while vol > 0:
            el = [j for j, (l, r) in enumerate(bins_iv) if l <= a <= r and rem[j] > 0]
            if not el: return False, None, None
            if rule == 'edf': j = min(el, key=lambda j: (bins_iv[j][1], j))
            else:             j = max(el, key=lambda j: (bins_iv[j][1], -j))   # control: latest deadline first
            x = min(vol, rem[j]); rem[j] -= x; vol -= x; used.add(j)
        assign[idx] = used
        if len(used) > 1: split.add(idx)
    return True, assign, split

def round_cost_for_guess(items, ivs, rule='edf', larges_fixed=None):
    """Method 2 for one guess of intervals.  Enumerate large assignments (or use the one given).
    Returns (min cost over large assignments, list of dicts for diagnostics) or (None,..)"""
    b = len(ivs)
    large = [i for i, (s, a) in enumerate(items) if s * b > CAP]
    if len(large) >= b * b: return None
    small = [(i, items[i]) for i in range(len(items)) if i not in set(large)]
    small.sort(key=lambda p: p[1][1])
    elig = [[j for j in range(b) if ivs[j][0] <= items[i][1] <= ivs[j][1]] for i in large]
    best = None
    choices = [larges_fixed] if larges_fixed is not None else itertools.product(*elig)
    for ch in choices:
        rem = [CAP] * b
        okc = True
        for i, j in zip(large, ch):
            rem[j] -= items[i][0]
            if rem[j] < 0: okc = False; break
        if not okc: continue
        ok, assign, split = greedy_fractional(small, ivs, rem, rule)
        if not ok: continue
        bins = [[] for _ in range(b)]
        for i, j in zip(large, ch): bins[j].append(items[i])
        for i, js in assign.items():
            if len(js) == 1: bins[next(iter(js))].append(items[i])
        extra = [items[i] for i in split]
        cost = sum(bin_cost(x) for x in bins if x) + (bin_cost(extra) if extra else 0)
        info = (len(split), sum(items[i][0] for i in split), cost, b)
        if best is None or cost < best[0]: best = (cost, info)
    return best

def round_cost(items, K, rule='edf'):
    """Method 2, all guesses b=2..K (and b=1 test)."""
    n = len(items); best = None
    if sum(s for s, _ in items) <= CAP: best = bin_cost(items)
    T = sorted(set(a for _, a in items))
    I = [(l, r) for l in T for r in T if l <= r]
    for b in range(2, min(K, n) + 1):
        for ivs in itertools.combinations_with_replacement(I, b):
            res = round_cost_for_guess(items, list(ivs), rule)
            if res and (best is None or res[0] < best): best = res[0]
    return best

def block_cost(items, K, use_nf=True, use_round=True, rule='edf'):
    c = []
    if use_nf: c.append(part_cost(next_fit(items)))
    if use_round:
        r = round_cost(items, K, rule)
        if r is not None: c.append(r)
    return min(c) if c else None

def dp_cost(items, t, K, **kw):
    """consecutive blocks of the arrival-sorted list with span <= t"""
    srt = sorted(items, key=lambda x: x[1]); n = len(srt)
    F = [0] + [None] * n
    cache = {}
    for j in range(1, n + 1):
        for i in range(j, 0, -1):
            if srt[j-1][1] - srt[i-1][1] > t: break
            blk = tuple(srt[i-1:j])
            if blk not in cache: cache[blk] = block_cost(list(blk), K, **kw)
            c = cache[blk]
            if c is None or F[i-1] is None: continue
            v = F[i-1] + c
            if F[j] is None or v < F[j]: F[j] = v
    return F[n]
