# Independent implementation of Definition 9 with Python sets; compares the minimum gas size.
import sys, itertools
def min_gas(n, k, edges):
    N = [{v} for v in range(n)]
    for a, b in edges:
        N[a].add(b); N[b].add(a)
    V = frozenset(range(n))
    def cover(pos):
        return set().union(*(N[c] for c in pos))
    start = [(p, V - cover(p)) for p in itertools.combinations_with_replacement(range(n), k)]
    seen, todo = set(start), list(start)
    best = min(len(g) for _, g in start)
    while todo:
        pos, gas = todo.pop()
        seen_now = cover(pos)
        spread = set(gas) | {v for v in V if v not in seen_now and N[v] & gas}
        for new in itertools.product(*(N[c] for c in pos)):
            new = tuple(sorted(new))
            state = (new, frozenset(spread - cover(new)))
            if state not in seen:
                seen.add(state); todo.append(state); best = min(best, len(state[1]))
    return best
count, diff, hist = 0, 0, {}
for line in sys.stdin:
    f = line.split(); n, k, m = map(int, f[:3])
    edges = [tuple(map(int, e.split('-'))) for e in f[3:]]
    mine = min_gas(n, k, edges); count += 1; diff += mine != m
    hist[(k, min(mine, 3))] = hist.get((k, min(mine, 3)), 0) + 1
print('compared', count, 'disagreements', diff, 'by (cleaners, min gas capped at 3):', sorted(hist.items()))
