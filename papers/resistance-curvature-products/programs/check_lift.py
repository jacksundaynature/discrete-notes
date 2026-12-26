"""Steps 2 and 3 carried out literally, with the fractional optimum of lambda, and every vertex subset tested"""
import sys; from rc import *
NM = int(sys.argv[1]); Gs = {n: graphs(n) for n in range(2, 7)}; done = 0; frac = 0; neg = 0
for m in (2, 3, 4):
    for h in Gs[m]:
        M, y, _ = minmaxdeg(m, h)
        if M != F(2*(m-1), m): continue
        for n in Gs:
            if n*m > NM: continue
            for g in Gs[n]:
                l, r, x = lam(n, g)
                if l >= m: continue
                k = len(g); T = []                       # a spanning tree with weight two, uniform r
                for i, e in enumerate(g):
                    if ncomp(n, [g[t] for t in T]+[e]) < ncomp(n, [g[t] for t in T]): T.append(i)
                r0 = [F(1, n)]*n; x0 = [F(2*(i in T)) for i in range(k)]; ep = F(1, 2)
                P = lambda r, x: [r[v]+sum(x[i] for i in range(k) if v in g[i])/2 for v in range(n)]
                while True:
                    r1 = [(1-ep)*p+ep*q for p, q in zip(r, r0)]; x1 = [(1-ep)*p+ep*q for p, q in zip(x, x0)]
                    if max(P(r1, x1)) < m and min(r1) > 0: break
                    ep /= 2
                A = [{i: F(-1)} for i in range(k)]; b = [-t for t in x1]
                for s in range(1, (1 << n)-1):
                    A.append({i: F(1, 2) for i, (p, q) in enumerate(g) if (s >> p ^ s >> q) & 1}); b.append(1-sum(r1[v] for v in range(n) if s >> v & 1))
                _, x2, _ = cert([F(1)]*k, A, b, 10**5); p = P(r1, x2)
                for s in range(1, 1 << n): assert sum(x2[i] for i, (u, v) in enumerate(g) if s >> u & s >> v & 1) <= 2*(bin(s).count('1')-1)
                z = [x2[i]/m for i in range(k) for _ in range(m)]+[(m-p[v])/(m-1)*t for v in range(n) for t in y]
                ed = product(n, g, m, h); assert in_tree_polytope(n*m, ed, z)
                d = degrees(n*m, ed, z); assert all(d[v*m+i] == 2-2*r1[v]/m and d[v*m+i] < 2 for v in range(n) for i in range(m))
                done += 1; frac += any(t.denominator > 1 for t in x)
                # control: x1 may violate (4); moving weight from the fibre of a vertex to horizontal edges must be caught
                z[0] += F(3, 2); z[-1] -= F(3, 2); neg += not in_tree_polytope(n*m, ed, z)
print('lifts verified', done, 'of which optimum fractional', frac, '| perturbed vectors rejected', neg); assert neg == done
