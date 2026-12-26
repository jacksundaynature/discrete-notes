"""Brute force, independent of the proof: is there a cycle of profitable adjacent swaps for two agents?
All picking sequences, all pairs of true orders, all bids. Controls: cases in which cycles are known to exist."""
import itertools

def bundles(bids, s, n):
    gone = set(); B = [set() for _ in range(n)]
    for k in s:
        x = next(y for y in bids[k] if y not in gone); gone.add(x); B[k].add(x)
    return B

def has_cycle(m, n, s, values, neighbours, starts):
    val = {}
    def u(st):
        if st not in val: val[st] = [sum(values[k][x] for x in B) for k, B in enumerate(bundles(st, s, n))]
        return val[st]
    def moves(st):
        for k in range(n):
            for r in neighbours(st[k]):
                t = st[:k] + (r,) + st[k+1:]
                if u(t)[k] > u(st)[k]: yield t
    colour = {}
    for st in starts:
        if st in colour: continue
        colour[st] = 1; stack = [(st, moves(st))]
        while stack:
            x, it = stack[-1]; y = next(it, None)
            if y is None: colour[x] = 2; stack.pop()
            elif colour.get(y) == 1: return True
            elif y not in colour: colour[y] = 1; stack.append((y, moves(y)))
    return False

def adjacent(r): return [r[:j] + (r[j+1], r[j]) + r[j+2:] for j in range(len(r) - 1)]
def anyswap(r):
    out = []
    for i, j in itertools.combinations(range(len(r)), 2):
        q = list(r); q[i], q[j] = q[j], q[i]; out.append(tuple(q))
    return out
def powers(order): return {x: 2 ** (len(order) - 1 - i) for i, x in enumerate(order)}

for m in (2, 3, 4):
    P = list(itertools.permutations(range(m))); S = list(itertools.product(P, P)); tot = cyc = 0
    for s in itertools.product((0, 1), repeat=m):
        for t in P:
            tot += 1; cyc += has_cycle(m, 2, s, (powers(P[0]), powers(t)), adjacent, S)
    print(f"m={m}, adjacent swaps, all sequences, all bids: {tot} cases, {cyc} with a cycle")
    assert cyc == 0
P = list(itertools.permutations(range(4))); S = list(itertools.product(P, P))
c = sum(has_cycle(4, 2, (0, 1, 0, 1), (powers(P[0]), powers(t)), anyswap, S) for t in P)
print(f"control, m=4, arbitrary swaps, round robin, all bids: {c} of {len(P)} cases with a cycle"); assert c > 0
f = lambda w: tuple("abcde".index(x) for x in w)
v = [dict(zip(range(5), z)) for z in ((3, 1, 2, 5, 4), (4, 5, 1, 3, 2), (2, 4, 1, 3, 5))]
c3 = has_cycle(5, 3, (0, 1, 2, 0, 1), v, adjacent, [(f("deacb"), f("badec"), f("ebdac"))])
print("control, three agents, the example of Proposition 3.16 of the source: cycle", c3); assert c3
