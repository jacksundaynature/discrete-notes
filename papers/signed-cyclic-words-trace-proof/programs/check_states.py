"""The second equation (8) on states at one point (p,q,u): M_{c,-c} Lambda_c(eps_n) = theta_c^n Lambda_{-c}(eps_n) for n<=4 and both signs c, on all stacks up to the given
size. The vectors Lambda_c(eps_n) are computed from the recurrence. Control: theta_c^(n+1)."""
from stack import M, add, cut, Z, theta, t, u

N, E = 4, 20
vec = {}
for c in (1, -1):
    e = [Z(c, E)]
    for n in range(N):
        g = add((1 - t, M(e[n], c, c, E)), (-1 - theta[c], e[n]))
        if n:
            g = add((1, g), (-u * theta[c] * (1 - t**n), e[n - 1]))
        e.append(cut(g, E - (n + 1) * (n + 2) // 2))  # one token removes at most one unit from each run
    vec[c] = e
for c in (1, -1):
    for n in range(N + 1):
        S = E - (n + 1) * (n + 2) // 2
        left = cut(M(vec[c][n], c, -c, E), S)
        right = lambda k: cut({a: theta[c] ** k * x for a, x in vec[-c][n].items()}, S)
        print('c =', c, 'n =', n, 'size <=', S, 'states', len(left), left == right(n), 'control', left == right(n + 1))
