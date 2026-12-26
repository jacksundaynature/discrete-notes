"""Exhaustive check of the two instances (envy-cycle elimination, one strategic agent).

The last agent is the strategic one. Her report enters the mechanism only through
the set of bundles she envies (and, for Preferred-Item, the item she takes).
The search lets her choose ANY set of non-empty bundles afresh at every evaluation
of the envy graph, and ANY available item when she is selected. This covers every
monotone report and every preference list. All simple envy cycles are tried at
every rotation, which covers every fixed order over cycles. The set of final
allocations found therefore contains every allocation the mechanism can produce."""
from functools import lru_cache
from itertools import combinations

ALL = "all"  # marker: explore every choice

def subsets(xs):
    for r in range(len(xs)+1):
        yield from combinations(xs, r)

def cycles(n, edges):
    """All simple directed cycles, each once (starting at its smallest vertex)."""
    out = []
    def walk(path):
        for k in range(path[0], n):
            if (path[-1], k) in edges:
                if k == path[0] and len(path) > 1:
                    out.append(tuple(path))
                elif k not in path:
                    walk(path+[k])
    for s in range(n):
        walk([s])
    return out

class Instance:
    def __init__(self, goods, bids, rule, order_lists=None, report=None, my_list=None):
        self.goods, self.bids, self.rule = goods, bids, rule
        self.n, self.m = len(bids)+1, len(goods)
        self.me = self.n-1
        self.report, self.my_list, self.lists = report, my_list, order_lists

    def value(self, i, S):
        return sum(self.bids[i][g] for g in range(self.m) if S >> g & 1)

    def graphs(self, A):
        """All envy graphs compatible with the target's (possibly unknown) report."""
        n, me = self.n, self.me
        E = {(i, j) for i in range(me) for j in range(n)
             if i != j and self.value(i, A[i]) < self.value(i, A[j])}
        others = [j for j in range(me) if A[j]]
        if self.report is None:
            choices = subsets(others)
        else:
            w = lambda S: sum(self.report[g] for g in range(self.m) if S >> g & 1)
            choices = [[j for j in others if w(A[me]) < w(A[j])]]
        for c in choices:
            yield E | {(me, j) for j in c}

    def select(self, E):
        n = self.n
        sources = [j for j in range(n) if not any((i, j) in E for i in range(n))]
        if self.rule != "standard":
            envious = [j for j in sources if any((j, k) in E for k in range(n))]
            sources = envious or sources
        return sources[0]

    def items(self, i, used):
        free = [g for g in range(self.m) if not used >> g & 1]
        if self.rule != "preferred":
            return free[:1]
        if i != self.me:
            return [next(g for g in self.lists if g in free)]
        if self.my_list is None:
            return free
        return [next(g for g in self.my_list if g in free)]

    def outcomes(self):
        @lru_cache(maxsize=None)
        def resolve(A, used):
            """Rotate envy cycles until none is left, then allocate the next item."""
            res = set()
            for E in self.graphs(A):
                cs = cycles(self.n, E)
                if cs:
                    for c in cs:
                        B = list(A)
                        for t, i in enumerate(c):
                            B[i] = A[c[(t+1) % len(c)]]
                        res |= resolve(tuple(B), used)
                elif used == (1 << self.m)-1:
                    res.add(A)
                else:
                    i = self.select(E)
                    for g in self.items(i, used):
                        B = list(A); B[i] |= 1 << g
                        res |= resolve(tuple(B), used | 1 << g)
            return frozenset(res)
        return resolve((0,)*self.n, 0)

    def name(self, S):
        return "".join(self.goods[g] for g in range(self.m) if S >> g & 1) or "-"

# ---------------------------------------------------------------- the instances
G5, G6 = "pqrts", "dpqrts"
STD = [[2,1,5,0,3], [1,5,0,0,1], [5,0,0,1,0]]
PRI = [[10,1,2,3,4,5], [1,2,1,5,0,3], [5,1,2,0,0,0], [0,5,0,0,1,0]]
CASES = [("Standard", G5, STD, "standard", None, [2,0,0,1,1]),
         ("Priority", G6, PRI, "priority", None, [0,2,0,0,1,1]),
         ("Preferred-Item", G6, PRI, "preferred", [0,1,2,3,4,5], [0,2,0,0,1,1])]

def analyse(title, goods, bids, rule, lists, report):
    inst = Instance(goods, bids, rule, lists)
    out = inst.outcomes()
    me = inst.me
    bundles = sorted({inst.name(A[me]) for A in out})
    p, q, r = goods.index("p"), goods.index("q"), goods.index("r")
    with_p = [A for A in out if A[me] >> p & 1]
    together = all(any(S >> q & 1 and S >> r & 1 for S in A[:me]) for A in with_p)
    print(title, "| final allocations:", len(out), "| possible bundles of the last agent:", bundles)
    print("   allocations giving her p:", len(with_p), "| q and r in one other bundle in all of them:", together)
    fixed = Instance(goods, bids, rule, lists, report=report,
                     my_list=list(range(len(goods)))).outcomes()
    print("   report", report, "gives:", sorted(" ".join(inst.name(S) for S in A) for A in fixed))

if __name__ == "__main__":
    for case in CASES:
        analyse(*case)
    print("reports whose outcome depends on which envy cycle is rotated first")
    for (title, goods, bids, rule, lists, _), rep in zip(CASES, ([1,0,0,1,0], [1,1,0,0,1,0], [1,1,0,0,1,0])):
        inst = Instance(goods, bids, rule, lists, report=rep, my_list=list(range(len(goods))))
        print("  ", title, rep, sorted(" ".join(inst.name(S) for S in A) for A in inst.outcomes()))
    print("controls (the conclusion must fail)")
    c = [row[:] for row in STD]; c[2][0] = 0
    analyse("Standard, agent 3 bids 0 on p", G5, c, "standard", None, [1,1,2,1,0])
    c = [row[:] for row in PRI]; c[3][1] = 0
    analyse("Priority, agent 4 bids 0 on p", G6, c, "priority", None, [0,0,1,0,0,0])
    analyse("Preferred-Item, agent 4 bids 0 on p", G6, c, "preferred", [0,1,2,3,4,5], [0,0,1,0,0,0])
