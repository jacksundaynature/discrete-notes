# The O(L^2) treatment of a cycle block with at least one deleted cycle edge (Section 5 of the notes),
# without enumerating deletion sets.  Pieces of a path with hanging parts are handled by the centre rule:
# either all heights <= s/2 and there is a doubled centre Z with 2h_i + |2pos_i - Z| <= s, or exactly one
# vertex p* has height H > s/2 and every other vertex has h_i <= s - H - |pos_i - pos_p*|.
INF = 10 ** 9

def piece_cost(pos, cst, s, ub=None):
    # pos: positions on a line; cst[i][h]: cost of height h at vertex i; ub[i]: extra upper bound on h_i
    m = len(pos)
    if ub is None: ub = [s] * m
    if any(u < 0 for u in ub): return INF
    best = INF
    lo, hi = 2 * min(pos), 2 * max(pos)
    for Z in range(lo, hi + 1):
        tot = 0
        for i in range(m):
            b = min((s - abs(2 * pos[i] - Z)) // 2, ub[i], s // 2)
            if b < 0: tot = INF; break
            tot += min(cst[i][h] for h in range(b + 1))
        best = min(best, tot)
    for q in range(m):
        for H in range(s // 2 + 1, min(s, ub[q]) + 1):
            tot = cst[q][H]
            for i in range(m):
                if i == q: continue
                b = min(s - H - abs(pos[i] - pos[q]), ub[i])
                if b < 0: tot = INF; break
                tot += min(cst[i][h] for h in range(b + 1))
            best = min(best, tot)
    return best

def path_cost(cs, s):
    # least cost to cut a path with hanging parts into pieces of diameter <= s (cuts counted)
    m = len(cs); dp = [INF] * (m + 1); dp[0] = -1
    for j in range(1, m + 1):
        for i in range(j):
            if dp[i] >= INF: continue
            seg = piece_cost(list(range(j - i)), cs[i:j], s)
            if seg < INF: dp[j] = min(dp[j], dp[i] + 1 + seg)
    return dp[m]

def broken_g(L, s, cost):
    # cost[0] is v (height 0 only); returns g[x] over solutions deleting >= 1 cycle edge
    g = [INF] * (s + 1)
    for a in range(L):
        for b in range(L - a):
            verts = [L - k for k in range(b, 0, -1)] + [0] + list(range(1, a + 1))
            pos = list(range(-b, a + 1))
            if a + b == L - 1:
                dele = 1; mid = 0
            else:
                dele = 2
                midv = list(range(a + 1, L - b))
                mid = path_cost([cost[i] for i in midv], s)
                if mid >= INF: continue
            cs = [cost[i] for i in verts]
            for x in range(s + 1):
                ub = [x - abs(p) for p in pos]
                pc = piece_cost(pos, cs, s, ub)
                if pc < INF: g[x] = min(g[x], dele + mid + pc)
    return g
