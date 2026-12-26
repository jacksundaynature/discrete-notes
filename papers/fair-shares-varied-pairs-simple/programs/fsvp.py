"""Exact checks for Fair Shares and Varied Pairs, written from the definitions.

usage: python3 fsvp.py check N_MAX     the theorem and the steps of the proof, n = 1..N_MAX
       python3 fsvp.py control N_MAX   deliberately broken variants; each must fail somewhere
"""
import sys
from collections import Counter


def partitions(n, smallest=1):
    """Partitions of n as non-decreasing tuples."""
    if n == 0:
        yield ()
        return
    for first in range(smallest, n + 1):
        for rest in partitions(n - first, first):
            yield (first,) + rest


def options(p, split=True, merge=True):
    heaps = Counter(p)
    out = set()
    if split:
        for a in heaps:
            for parts in range(2, a + 1):
                if a % parts == 0:
                    q = list(p)
                    q.remove(a)
                    q += [a // parts] * parts
                    out.add(tuple(sorted(q)))
    if merge:
        sizes = sorted(heaps)
        for i, a in enumerate(sizes):
            for b in sizes[i + 1:]:          # different sizes only
                q = list(p)
                q.remove(a)
                q.remove(b)
                q.append(a + b)
                out.add(tuple(sorted(q)))
    return out


def build(n, **rules):
    pos = list(partitions(n))
    index = {p: i for i, p in enumerate(pos)}
    succ = [[index[q] for q in options(p, **rules)] for p in pos]
    return pos, succ


def coarsest_congruence(succ):
    """Class labels of the largest congruence (partition refinement from one class)."""
    label = [0] * len(succ)
    count = 1
    while True:
        table = {}
        new = [table.setdefault((label[i], frozenset(label[j] for j in s)), len(table))
               for i, s in enumerate(succ)]
        if len(table) == count:
            return new
        label, count = new, len(table)


def is_congruence(succ, label):
    seen = {}
    return all(seen.setdefault(label[i], frozenset(label[j] for j in s))
               == frozenset(label[j] for j in s) for i, s in enumerate(succ))


def rank(p):
    return sum(1 for a in p if a > 1)


def nonunit(p):
    return tuple(a for a in p if a > 1)


def distance_to_terminal(succ):
    back = [[] for _ in succ]
    for i, s in enumerate(succ):
        for j in s:
            back[j].append(i)
    dist = [None] * len(succ)
    layer = [i for i, s in enumerate(succ) if not s]
    d = 0
    while layer:
        for i in layer:
            dist[i] = d
        nxt = {i for j in layer for i in back[j] if dist[i] is None}
        layer, d = list(nxt), d + 1
    return dist


def lower_set(pos, succ, i):
    r = rank(pos[i])
    return {nonunit(pos[j]) for j in succ[i] if rank(pos[j]) == r - 1}


def reconstruct(ds, pick=min):
    """Step 3 of the proof; pick=max is the broken control."""
    b = pick(ds)
    if len(ds) == 1:
        return b + (b[0],)
    return b + (max(sum(d) for d in ds) - sum(b),)


def check(n):
    pos, succ = build(n)
    moves = sum(map(len, succ))
    label = coarsest_congruence(succ)
    assert is_congruence(succ, label)
    assert len(set(label)) == len(pos), ("not simple", n)
    dist = distance_to_terminal(succ)
    assert all(dist[i] == rank(p) for i, p in enumerate(pos)), ("Step 1", n)
    # Step 2: longest walk inside the layer r = 1
    for i, p in enumerate(pos):
        if rank(p) == 1:
            length, cur = 0, i
            while True:
                inside = [j for j in succ[cur] if rank(pos[j]) == 1]
                if not inside:
                    break
                assert len(inside) == 1
                cur, length = inside[0], length + 1
                assert length <= n
            assert length == n - nonunit(p)[0], ("Step 2", n, p)
    # Step 3
    for i, p in enumerate(pos):
        if rank(p) >= 2:
            assert reconstruct(lower_set(pos, succ, i)) == nonunit(p), ("Step 3", n, p)
    print(f"n={n:2d} positions={len(pos):6d} moves={moves:8d} classes={len(set(label)):6d} steps=ok",
          flush=True)
    return len(pos), moves


def control(n_max):
    for name, rules in (("splits only", dict(merge=False)), ("merges only", dict(split=False))):
        for n in range(1, n_max + 1):
            pos, succ = build(n, **rules)
            k = len(set(coarsest_congruence(succ)))
            if k < len(pos):
                print(f"control {name}: first non-simple n={n} ({k} classes, {len(pos)} positions)")
                break
        else:
            raise SystemExit(f"control {name} not detected")
    # a planted twin (same options as an existing position) must be merged with it
    pos, succ = build(n_max)
    succ.append(list(succ[0]))
    label = coarsest_congruence(succ)
    assert label[0] == label[-1] and len(set(label)) == len(pos)
    print(f"control planted twin, n={n_max}: detected")
    # wrong reconstruction rule
    bad = 0
    for i, p in enumerate(pos):
        if rank(p) >= 2 and reconstruct(lower_set(pos, succ[:-1], i), pick=max) != nonunit(p):
            bad += 1
    assert bad
    print(f"control lex-greatest instead of lex-least, n={n_max}: {bad} positions reconstructed wrongly")


if __name__ == "__main__":
    mode, n_max = sys.argv[1], int(sys.argv[2])
    if mode == "check":
        tot = [check(n) for n in range(1, n_max + 1)]
        print(f"total n=1..{n_max}: positions={sum(t[0] for t in tot)} moves={sum(t[1] for t in tot)}")
    elif mode == "control":
        control(n_max)
    else:
        raise SystemExit("mode: check or control")
