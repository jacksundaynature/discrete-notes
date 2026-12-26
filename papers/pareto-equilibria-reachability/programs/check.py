"""Exact checks for the report.  Python 3, standard library only.
A game is a finite DAG of vertices with absorbing sinks; every vertex has an owner and a set of labels
(the players whose target contains it).  Strategies are pure and history dependent; since the graph is
unrolled into a tree from the initial vertex, a strategy is a choice at every owned tree node."""
import itertools, random

INF = float('inf')

def build(a, b, clauses, layout='paper'):
    """The reduction.  Variables x1..xa (existential), y1..yb (universal); a clause is a tuple of nonzero
    integers, |l| <= a for x-variables and a < |l| <= a+b for y-variables.  Returns (succ, owner, label, root).
    layout 'paper': clause players on one vertex at the start of the ordinary branch (as in the reduction).
    layout 'late' : that vertex is moved to the end of the ordinary branch (used for costs)."""
    succ, owner, label = {}, {}, {}
    def node(name, own='-', lab=()):
        succ[name] = []; owner[name] = own; label[name] = frozenset(lab); return name
    K = [('K', j) for j in range(len(clauses))]
    sat_by = lambda var, val: [('K', j) for j, c in enumerate(clauses) if (var if val else -var) in c]
    root = node('root', 'D')
    def chain(prefix, start, variables, mark, ordinary):
        """a choice vertex per variable; its two successors carry the labels and lead to the next choice vertex"""
        ends = [start]
        for v in variables:
            ch = node((prefix, 'c', v), 'D')
            for e in ends: succ[e].append(ch)
            ends = []
            for val in (0, 1):
                lab = ([('M', v, val)] if mark(v) else []) + ([] if ordinary else sat_by(v, val))
                s = node((prefix, 'l', v, val), '-', lab); succ[ch].append(s); ends.append(s)
        return ends
    def then(ends, name, lab=()):
        n = node(name, '-', lab)
        for e in ends: succ[e].append(n)
        return n
    # ordinary branch
    o = node('o0'); succ[root].append(o)
    od = node('oD', '-', [('D',)] + (K if layout == 'paper' else [])); succ[o].append(od)
    ends = chain('o', od, range(1, a+1), lambda v: True, True)
    for v in range(a+1, a+b+1):                       # padding, as long as the y-assignments
        ends = [then(ends, ('o', 'p1', v))]; ends = [then(ends, ('o', 'p2', v))]
    if layout == 'late':
        ends = [then(ends, 'oK', K)]
    s = then(ends, 'osink'); succ[s].append(s)
    # challenge branch
    g = node('gate', 'G'); succ[root].append(g)
    veto = node('veto', '-', [('G',)]); succ[g].append(veto); succ[veto].append(veto)
    adm = node('adm', '-', [('D',), ('B',)]); succ[g].append(adm)
    ends = chain('c', adm, range(1, a+b+1), lambda v: v <= a, False)
    s = then(ends, 'csink'); succ[s].append(s)
    return succ, owner, label, root

def players(a, m):
    return [('D',), ('G',), ('B',)] + [('M', v, t) for v in range(1, a+1) for t in (0, 1)] + [('K', j) for j in range(m)]

class Tree:
    """unrolled tree; a node is the tuple of vertices of its history; leaves are the first visit of a sink"""
    def __init__(self, succ, owner, label, root):
        self.succ, self.owner, self.label = succ, owner, label
        self.children = {}; self.nodes = []
        def grow(h):
            self.nodes.append(h); v = h[-1]
            kids = [] if succ[v] == [v] else [h + (w,) for w in succ[v]]
            self.children[h] = kids
            for k in kids: grow(k)
        grow((root,))
        self.choice = {p: [h for h in self.nodes if len(self.children[h]) > 1 and owner[h[-1]] == p] for p in ('D', 'G')}
    def leaves(self):
        return [h for h in self.nodes if not self.children[h]]
    def outcome(self, prof):
        h = self.nodes[0]
        while self.children[h]:
            h = self.children[h][prof[h]] if len(self.children[h]) > 1 else self.children[h][0]
        return h
    def cost(self, play, i):
        for t, v in enumerate(play):
            if i in self.label[v]: return t
        return INF
    def best_deviation(self, prof, who, i):
        """least cost that player i (owner 'who' of choice nodes) can get if only his choices change"""
        def rec(h):
            if i in self.label[h[-1]]: return len(h) - 1
            kids = self.children[h]
            if not kids: return INF
            if len(kids) > 1 and self.owner[h[-1]] == who: return min(rec(k) for k in kids)
            return rec(kids[prof[h]] if len(kids) > 1 else kids[0])
        return rec(self.nodes[0])

def solve(a, b, clauses, layout, quantitative):
    """returns (decision of PODP, max NE welfare, set of NE payoffs, list of all play payoffs)"""
    T = Tree(*build(a, b, clauses, layout)); P = players(a, len(clauses))
    pay = lambda play: tuple(T.cost(play, i) for i in P) if quantitative else frozenset(i for i in P if T.cost(play, i) < INF)
    plays = [pay(l) for l in T.leaves()]
    def dominated(p):
        if quantitative: return any(all(x <= y for x, y in zip(q, p)) and q != p for q in plays)
        return any(p < q for q in plays)
    nodes = T.choice['D'] + T.choice['G']; ne = set(); best = -1
    for bits in itertools.product(range(2), repeat=len(nodes)):
        prof = dict(zip(nodes, bits)); play = T.outcome(prof); c = {i: T.cost(play, i) for i in P}
        ok = all(T.best_deviation(prof, who, i) >= c[i] for who, i in (('D', ('D',)), ('G', ('G',))))
        if ok:
            ne.add(pay(play)); best = max(best, sum(1 for i in P if c[i] < INF))
    return any(not dominated(p) for p in ne), best, ne, plays, T

def qbf(a, b, clauses):
    """exists x forall y: not C(x,y)"""
    def C(asg): return all(any((l > 0) == asg[abs(l)] for l in c) for c in clauses)
    return any(all(not C(dict(zip(range(1, a+b+1), xs+ys))) for ys in itertools.product([False, True], repeat=b))
               for xs in itertools.product([False, True], repeat=a))

def printed_procedure(T, P, best):
    """the procedure after Lemma 3.2 of the source, read literally: answer 'no' iff some SCC reachable from the
    initial state meets more than best target sets.  In this graph every SCC is a single vertex."""
    reach = {h[-1] for h in T.nodes}
    return not any(len([i for i in P if i in T.label[v]]) > best for v in reach)

def count_reading(plays, best):
    """the same procedure read as: answer 'no' iff some play has more than best winners"""
    return not any(len(p) > best for p in plays)

def instances(rng):
    out = [(1, 0, ()), (1, 0, ((1,),)), (1, 0, ((-1,),)), (1, 0, ((1,), (-1,)))]
    for a, b in [(1, 0), (1, 1), (2, 0), (1, 2), (2, 1)]:
        lits = [l for v in range(1, a+b+1) for l in (v, -v)]
        cls = [()] + [c for k in (1, 2) for c in itertools.combinations(lits, k)]
        for m in range(0, 3):
            for cl in itertools.combinations(cls, m):
                if (a, b) in [(1, 2), (2, 1)] and rng.random() > 0.35: continue
                out.append((a, b, cl))
    return out

if __name__ == "__main__":
    rng = random.Random(160); allok = True
    # 1. the example with one variable and no clause
    for layout, quant in (('paper', False), ('late', False), ('late', True)):
        ans, best, ne, plays, T = solve(1, 0, (), layout, quant)
        lit = printed_procedure(T, players(1, 0), best)
        print(f"Example x, no clause ({'costs' if quant else 'winners'}, {layout}): correct answer {'yes' if ans else 'no'}" + ("" if quant else f", printed procedure answers {'yes' if lit else 'no'}"))
        allok &= (not ans) and (quant or lit)
        if layout == 'paper' and not quant:
            print(f"Example x, no clause: correct answer {'yes' if ans else 'no'}, formula {'true' if qbf(1, 0, ()) else 'false'}, printed procedure answers {'yes' if lit else 'no'}, max NE welfare {best}")
            allok &= (not ans) and lit and best == 2
    # 2. the example of the review (one clause x)
    ans, best, ne, plays, T = solve(1, 0, ((1,),), 'paper', False)
    print(f"Example clause x: correct answer {'yes' if ans else 'no'}, printed procedure {'yes' if printed_procedure(T, players(1, 1), best) else 'no'}, count reading {'yes' if count_reading(plays, best) else 'no'}")
    allok &= ans and printed_procedure(T, players(1, 1), best) and not count_reading(plays, best)
    # timing of Section 5
    okt = True
    for a, b in [(1, 0), (2, 1), (1, 3), (3, 2)]:
        T = Tree(*build(a, b, ((1,),), 'late'))
        for h in T.nodes:
            v = h[-1]; t = len(h)-1
            for i in T.label[v]:
                want = {('D',): 2, ('B',): 2, ('G',): 2}.get(i, 2*i[1]+2 if i[0] == 'M' else None)
                if i[0] == 'K': okt &= (t == 2*(a+b)+3) if v == 'oK' else (t <= 2*(a+b)+2)
                else: okt &= t == want
    print(f"Times of Section 5 (D, B, G at 2, M_i at 2i+2, clause vertex at 2(a+b)+3, challenge clauses by 2(a+b)+2): {okt}"); allok &= okt
    # 3. all small instances
    res = {}
    for a, b, cl in instances(rng):
        q = qbf(a, b, cl)
        for layout, quant in (('paper', False), ('late', False), ('late', True)):
            ans, best, ne, plays, T = solve(a, b, cl, layout, quant)
            r = res.setdefault((layout, quant), [0, 0, 0, 0, 0])
            r[0] += 1; r[1] += q; r[2] += ans != q
            if not quant:
                r[3] += printed_procedure(T, players(a, len(cl)), best) != q; r[4] += count_reading(plays, best) != q
    for (layout, quant), r in res.items():
        name = f"{'costs' if quant else 'winners'}, {layout}"
        line = f"Reduction ({name}): {r[0]} instances, {r[1]} true: mismatches {r[2]}"
        if not quant: line += f"; printed procedure wrong on {r[3]}, count reading wrong on {r[4]}"
        print(line); allok &= r[2] == 0 and r[1] not in (0, r[0])
    allok &= res[('paper', False)][3] > 0 and res[('paper', False)][4] > 0
    # 4. control: costs with the clause players at the start of the ordinary branch (they would be reached too early)
    bad = 0; n = 0
    for a, b, cl in instances(rng)[:200]:
        if not cl: continue
        n += 1; ans, *_ = solve(a, b, cl, 'paper', True); bad += ans != qbf(a, b, cl)
    print(f"Control (costs with the clause vertex at the start): wrong on {bad} of {n}"); allok &= bad > 0
    print("ALL OK" if allok else "FAILED")
