"""Independent check of the four-agent instance (written separately from ece.py).

Agents 0..3, items a..e. Agent 3 is strategic. State = tuple of bundles (strings).
Explicit depth-first search with a visited set; envy cycles are found as permutations."""
from itertools import combinations, permutations, product

ITEMS = "abcde"
BIDS = [(0, 1, 1, 0, 0), (0, 1, 0, 0, 0), (1, 1, 2, 0, 2)]
REPORT = (0, 2, 0, 1, 1)

def val(w, S):
    return sum(w[ITEMS.index(x)] for x in S)

def run(rule, bids=BIDS, report=None, lst=ITEMS):
    """All final allocations. report=None: agent 3 envies any non-empty bundles,
    chosen anew at each step, and (Preferred-Item) takes any item."""
    start = ("", "", "", "")
    todo, seen, final = [start], {start}, set()
    while todo:
        A = todo.pop()
        fixed = [(i, j) for i in range(3) for j in range(4) if val(bids[i], A[i]) < val(bids[i], A[j])]
        holders = [j for j in range(3) if A[j]]
        if report is None:
            mine = [c for r in range(len(holders)+1) for c in combinations(holders, r)]
        else:
            mine = [[j for j in holders if val(report, A[3]) < val(report, A[j])]]
        free = [x for x in ITEMS if x not in "".join(A)]
        for c in mine:
            E = set(fixed) | {(3, j) for j in c}
            succ = []
            for r in (2, 3, 4):
                for cyc in permutations(range(4), r):
                    if cyc[0] == min(cyc) and all((cyc[k], cyc[(k+1) % r]) in E for k in range(r)):
                        B = list(A)
                        for k in range(r):
                            B[cyc[k]] = A[cyc[(k+1) % r]]
                        succ.append(tuple(B))
            if not succ:
                if not free:
                    final.add(A)
                    continue
                src = [j for j in range(4) if all((i, j) not in E for i in range(4))]
                envious = [j for j in src if any((j, k) in E for k in range(4))]
                who = (envious or src)[0] if rule != "standard" else src[0]
                takes = free[:1]
                if rule == "preferred" and who == 3:
                    takes = free if report is None else [x for x in lst if x in free][:1]
                for x in takes:
                    B = list(A)
                    B[who] = "".join(sorted(B[who] + x))
                    succ.append(tuple(B))
            for s in succ:
                if s not in seen:
                    seen.add(s)
                    todo.append(s)
    return sorted(final)

def show(rule, bids=BIDS):
    out = run(rule, bids)
    mine = sorted({A[3] for A in out})
    print(rule, "| final allocations:", len(out), "| bundles of agent 4:", [b or "-" for b in mine])
    hers = [A for A in out if "b" in A[3]]
    print("   with b:", hers, "| a and c together elsewhere:", all(any("a" in S and "c" in S for S in A[:3]) for A in hers))
    print("   under report", REPORT, ":", run(rule, bids, REPORT))

if __name__ == "__main__":
    for rule in ("priority", "preferred"):
        show(rule)
    print("allocations of the relaxed search that some fixed report (values 0..2, any list) produces")
    for rule in ("priority", "preferred"):
        lists = [ITEMS] if rule == "priority" else ["".join(p) for p in permutations(ITEMS)]
        real = set()
        for r in product(range(3), repeat=5):
            for l in lists:
                real.update(run(rule, BIDS, r, l))
        relaxed = set(run(rule))
        print(f"  {rule}: {len(real & relaxed)} of {len(relaxed)}, not produced:",
              sorted(relaxed - real))
    print("controls (the conclusion must fail)")
    for i, k, v in ((0, 2, 0), (1, 1, 0), (2, 0, 0), (2, 4, 0)):
        c = [list(r) for r in BIDS]
        c[i][k] = v
        for rule in ("priority", "preferred"):
            out = run(rule, c)
            mine = sorted({A[3] for A in out})
            print(f"  agent {i+1} bids {v} on {ITEMS[k]}, {rule}: a or c reachable:",
                  any("a" in b or "c" in b for b in mine), "| bundles:", [b or "-" for b in mine])
            if (i, k) in ((1, 1), (2, 0)):
                got = [A[3] for A in run(rule, c, (1, 0, 0, 0, 0))]
                print("      fixed report (1,0,0,0,0) gives agent 4:", got, "under every choice of cycles")
    print("standard (not claimed):", sorted({A[3] or "-" for A in run("standard")}))
