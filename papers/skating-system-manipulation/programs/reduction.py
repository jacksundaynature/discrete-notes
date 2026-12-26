"""Two manipulators: the reduction from sums of two permutations to SkS manipulation.
Input: u_1..u_n with 2 <= u_i <= 2n and sum n(n+1). Candidates: 0 = target a, 1..n = c_i, n+1..2n = d_i; m = 2n+1, t = n+1."""
from sks import perfect
def counts(u, unique=True):
    n = len(u); m = 2*n+1; t = n+1; h = 2*n+2
    assert n >= 2 and all(2 <= x <= 2*n for x in u) and sum(u) == n*(n+1)
    M = [[h]*(m+1) for _ in range(m)]                       # M[c][p]: number of the other voters who place c at p
    M[0][1] -= 2
    for i in range(1, n+1): M[i][i+1] -= 2; M[n+i][t+i] -= 2
    def lower(c, x): M[c][1] += x; M[c][2] -= x             # lowers the sum of positions of c by x
    lower(0, 1); lower(n+1, -1)
    for i in range(1, n+1): lower(i, u[i-1]-2*i)
    if not unique:
        for i in range(1, n+1): lower(i, 1); lower(n+i, -1)
    R = h*m-2
    assert all(min(r[1:]) >= 0 and sum(r[1:]) == R for r in M) and all(sum(M[c][p] for c in range(m)) == R for p in range(1, m+1))
    return M
def profile(M):
    """ballots with these counts (a regular bipartite multigraph splits into perfect matchings)"""
    m = len(M); M = [r[:] for r in M]; out = []
    while sum(M[0][1:]):
        f = perfect({c: [p for p in range(1, m+1) if M[c][p]] for c in range(m)}, m); k = min(M[c][p] for c, p in f.items())
        b = [None]*m
        for c, p in f.items(): b[p-1] = c; M[c][p] -= k
        out += [tuple(b)]*k
    return out
