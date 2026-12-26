"""Exhaustive / sampled closure test of the graphical operations on small DAGs.

A structured model over a fixed DAG on nodes 0..n-1 (0<1<... topological) is a pair
(inner, hidden) of bit masks with hidden <= inner; its outer nodes are the parents of the
inner nodes that are not inner. Written from the definitions of arXiv:2609.03697v3
(Def. 4.4, 4.6, Lemmas 4.5, 4.7, 4.8); it shares no code with other programs.

usage: python3 closure.py [no-C | hide-one | strict]
strict: a gluing operand may not have a hidden node of the target as an outer node.
"""
import itertools, random, sys

CONTROL = sys.argv[1] if len(sys.argv) > 1 else ""


def bits(m):
    i = 0
    while m:
        if m & 1:
            yield i
        m >>= 1
        i += 1


def submasks(m):
    s = m
    while True:
        yield s
        if s == 0:
            return
        s = (s - 1) & m


class Dag:
    def __init__(self, n, par):
        self.n, self.par = n, par
        self.states = [(i, l) for i in range(1 << n) for l in submasks(i)]
        self.index = {s: k for k, s in enumerate(self.states)}
        self.comps = [self.components(*s) for s in self.states]
        self.S = [self.simplify(*s) for s in self.states]
        self.C = [self.extract(k) for k in range(len(self.states))]
        self.H = [self.mask({(i, l | r) for r in submasks(i & ~l)}) for i, l in self.states]
        # below[t]: list of (a, covered components) for every substructure a of t
        self.below = []
        for t, (i, l) in enumerate(self.states):
            row = []
            for ia in submasks(i):
                if CONTROL == "strict" and any(par[v] & l & ~ia for v in bits(ia)):
                    continue
                a = self.index[(ia, l & ia)]
                cov = 0
                for c, (ci, _) in enumerate(self.comps[t]):
                    if ci & ~ia == 0:
                        cov |= 1 << c
                row.append((a, cov))
            self.below.append(row)

    def mask(self, states):
        m = 0
        for s in states:
            m |= 1 << self.index[s]
        return m

    def components(self, inner, hidden):
        """non-trivial structural c-components as (inner mask, hidden mask)"""
        sup = []
        for y in bits(inner & ~hidden):
            s = 1 << y
            todo = [y]
            while todo:
                v = todo.pop()
                for p in bits(self.par[v] & hidden & ~s):
                    s |= 1 << p
                    todo.append(p)
            sup.append(s)
        # merge supports sharing a hidden node (= common hidden confounder)
        out = []
        for s in sup:
            keep = []
            for t in out:
                if s & t & hidden:
                    s |= t
                else:
                    keep.append(t)
            out = keep + [s]
        return [(s, s & hidden) for s in out]

    def simplify(self, inner, hidden):
        res = set()
        for d in submasks(inner):
            if all(not (self.par[v] & d) for v in bits(inner & ~d)):
                res.add((inner & ~d, hidden & ~d))
        return self.mask(res)

    def extract(self, k):
        return self.mask(set(self.comps[k]))

    def glue_step(self, have):
        new = have
        for t in range(len(self.states)):
            if have >> t & 1:
                continue
            full = (1 << len(self.comps[t])) - 1
            covs = {cov for a, cov in self.below[t] if have >> a & 1}
            if any(x | y == full for x in covs for y in covs):
                new |= 1 << t
        return new

    def close(self, have, unary=(), glue=False):
        while True:
            new = have
            for table in unary:
                for k in bits(new):
                    new |= table[k]
            if glue:
                new = self.glue_step(new)
            if new == have:
                return have
            have = new

    def apply(self, table, have):
        new = have
        for k in bits(have):
            new |= table[k]
        return new

    def check(self, K, stats):
        dec = [self.S] if CONTROL == "no-C" else [self.S, self.C]
        leaves = self.close(K, dec)
        normal = self.close(leaves, (), True)
        named = self.close(K, [self.S, self.C], True)
        full = self.close(K, [self.S, self.C, self.H], True)
        # blocks: extract a component first, then any unary operations inside it
        def blocks(have):
            inside = 0
            for k in bits(have):
                inside |= self.C[k]
            return have | self.close(inside, [self.S, self.C, self.H])
        blk = K
        while True:
            new = self.glue_step(blocks(self.apply(self.S, blk)))
            if new == blk:
                break
            blk = new
        blk_normal = self.close(self.close(blocks(K), [self.S, self.C]), (), True)
        final = self.apply(self.H, normal)
        if CONTROL == "hide-one":              # broken: final marginalisation of one node only
            final = normal
            for k in bits(normal):
                i, l = self.states[k]
                for v in bits(i & ~l):
                    final |= 1 << self.index[(i, l | 1 << v)]
        stats["cases"] += 1
        stats["A_fail"] += named != normal
        stats["blocks_fail"] += blk != blk_normal
        stats["B_fail"] += full != final
        stats["strictH"] += full != normal


def dags(n):
    pairs = [(a, b) for b in range(n) for a in range(b)]
    for code in range(1 << len(pairs)):
        par = [0] * n
        for j, (a, b) in enumerate(pairs):
            if code >> j & 1:
                par[b] |= 1 << a
        yield Dag(n, par)


def run(name, n, knowledge):
    stats = dict(cases=0, A_fail=0, blocks_fail=0, B_fail=0, strictH=0)
    for D in dags(n):
        for K in knowledge(D):
            D.check(K, stats)
    print(name, stats, flush=True)


def all_sets(D):
    return range(1 << len(D.states))


def small(r):
    def f(D):
        for s in range(1, r + 1):
            for c in itertools.combinations(range(len(D.states)), s):
                yield sum(1 << k for k in c)
    return f


def sampled(count, maxsize, seed):
    rng = random.Random(seed)

    def f(D):
        for _ in range(count):
            yield sum(1 << k for k in rng.sample(range(len(D.states)), rng.randint(1, maxsize)))
    return f


def two_node_counterexample():
    D = Dag(2, [0, 1])
    K = D.mask({(1, 0), (2, 0)})             # mu(dx), nu(dy|x)
    T = D.index[(3, 1)]                      # X hidden, Y observed
    leaves = D.close(K, [D.S, D.C, D.H])     # every unary operation before any gluing
    print("counterexample: target in full closure", bool(D.close(K, [D.S, D.C, D.H], True) >> T & 1),
          "| with all unary operations first", bool(D.close(leaves, (), True) >> T & 1))


if __name__ == "__main__":
    print("control:", CONTROL or "none")
    two_node_counterexample()
    run("n=1 all knowledge sets", 1, all_sets)
    run("n=2 all knowledge sets", 2, all_sets)
    run("n=3 all knowledge sets of size<=3", 3, small(3))
    run("n=3 random (400 per DAG, size<=8)", 3, sampled(400, 8, 1))
    run("n=4 random (300 per DAG, size<=6)", 4, sampled(300, 6, 2))
    run("n=5 random (3 per DAG, size<=6)", 5, sampled(3, 6, 3))
