"""Exact rational certificates of instability.
The periodic equation of Section 5 is written down explicitly (a_j in {0,1}, one term active at a time,
with h_k(t)=max(t-mu,0) for the gliding term and h_j=0 for the pushing terms) and integrated exactly: x is a piecewise polynomial in t with rational coefficients."""
from fractions import Fraction as F
def ev(p, t): 
    r = F(0)
    for c in reversed(p): r = r*t+c
    return r
def shift(p, d):                    # p(t-d)
    n = len(p); out = [F(0)]*n; cur = [F(1)]
    for k, c in enumerate(p):
        for i, v in enumerate(cur): out[i] += c*v
        cur = [(-d*(cur[i] if i < len(cur) else 0))+(cur[i-1] if i > 0 else 0) for i in range(len(cur)+1)]
    return out
def integ(p): return [F(0)]+[c/(k+1) for k, c in enumerate(p)]
def cycle(Ms, k, N):
    """term k glides for mass N, then every other term j pushes for mass Ms[j]. Returns x(T)/x(0)."""
    mu = Ms[k]; pieces = []         # (t0,t1,poly)
    x = F(1); t = F(0)
    while t < N:                    # glide: x'(t)=-x(max(t-mu,0))
        t1 = min(t+mu, N)
        if t == 0: q = [F(1)]
        else:
            a, b, p = pieces[-1]; q = shift(p, mu)
        I = integ(q); c = x+ev(I, t)
        p = [-v for v in I]; p[0] += c
        pieces.append((t, t1, p)); x = ev(p, t1); t = t1
    active = [(k, F(0), N)]
    for j in range(len(Ms)):
        if j != k:
            active.append((j, t, t+Ms[j])); x -= Ms[j]; t += Ms[j]   # x'=-x(0)=-1
    # windows: term k uses h=max(t-mu,0) while active; term j uses h=0 while active; h_i(t)=t otherwise
    for j, a, b in active:
        assert (min(b-a, mu) if j == k else b-a) <= Ms[j]
    return x, t
def fl(x): return float(x)
if __name__ == "__main__":
    tests = [([F(3, 2)], F(5, 2)), ([F(7484, 10000)]*2, F(17916, 10000)), ([F(4845, 10000)]*3, F(19186, 10000)),
             ([F(1, 3)+F(1, 10**4)]*4, F(8)), ([F(1, 4)+F(1, 10**4)]*5, F(8)), ([F(1, 9)+F(1, 10**4)]*10, F(8)),
             ([F(0.5), F(0.3), F(0.55)], F(8))]
    for Ms, N in tests:
        k = Ms.index(min(Ms)); r, T = cycle(Ms, k, N)
        print("M=", [round(fl(m), 6) for m in Ms], " glide mass", fl(N), " x(T)/x(0) = %.8f" % fl(r),
              " |ratio|>1:" if r < -1 else " ratio = -1:" if r == -1 else " no:", r <= -1)
