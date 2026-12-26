"""For every non-adjacent pair, take the disk that the proof names and test that it meets the segment."""
import random, sys, json
from fractions import Fraction as Fr
from obst import *

def rowseq(d):
    row = [3]; nxt = 7
    while 100 * nxt <= 48 * d: row.append(nxt); nxt *= 2
    if 100 * row[-1] < 45 * d: row.append((48 * d) // 100)
    return row

def certify(T, st):
    pos, edges, disks, nodes = build(T); D = set(disks)
    n = len(nodes); par = [None]*n
    for p, c in edges: par[c] = p
    def chain(i):
        out = [i]
        while par[out[-1]] is not None: out.append(par[out[-1]])
        return out[::-1]                 # root ... i
    chains = [chain(i) for i in range(n)]
    side = lambda p, c: 1 if nodes[p]['r'] == c else -1
    def need(cond, tag):
        if not cond: st['fail'][tag] = st['fail'].get(tag, 0) + 1
        return cond
    def use(case, c, P, Q):
        st['cases'][case] = st['cases'].get(case, 0) + 1
        need(c in D, case + ':disk-missing'); need(seg_hits(P, Q, c), case + ':no-hit')
    for a in range(n):
        for b in range(a+1, n):
            if par[a] == b or par[b] == a: continue
            A, B = chains[a], chains[b]
            m = 0
            while m < min(len(A), len(B)) and A[m] == B[m]: m += 1
            if m == len(A) or m == len(B):          # ancestor - descendant
                ch = A if len(A) > len(B) else B
                v = A[-1] if m == len(A) else B[-1]
                path = ch[m-1:]; z = path[-1]; w = path[1]; k = len(path) - 1
                sg = side(v, w); xv, tv = pos[v]
                G = lambda p, q: (xv + sg*p, tv + q)
                d = nodes[v]['dr' if sg == 1 else 'dl']
                X_ = sg*(pos[z][0]-xv); s = Fr(X_, 2*k); P, Q = pos[v], pos[z]
                need(X_ >= 20*k, 'eq(1)')
                row = rowseq(d)
                if s <= row[-1]:
                    p = next(p for p in row if p >= s); need(Fr(p, 3) <= s, 'ratio3'); need(20*row[-1] >= 9*d, 'P>=0.45d'); use('anc-row', G(p, 2), P, Q)
                elif 2*s >= d + 8:
                    use('anc-beyond', G(d+8, 1), P, Q)
                else:
                    W = nodes[w]; e = W['dr' if sg == 1 else 'dl']
                    if not need(e is not None, 'no-continuing-child'): continue
                    if 5*(e+8) <= 4*d: use('anc-child-beyond', G(d+e+8, 3), P, Q)
                    else:
                        need(10*e > 23*d, 'e>2.3d'); X = 4*s - d; need(X > 0 and k >= 3, 'X>0,k>=3'); need(X < d+16, 'X<d+16')
                        r2 = rowseq(e); idx = next(i for i, p in enumerate(r2) if p >= X); p = r2[idx]
                        if p == X: use('anc-childrow-center', G(d+p, 4), P, Q)
                        else:
                            q = r2[idx-1]; need(p <= 2*q, 'p<=2q')
                            if q >= 3*s - d: use('anc-childrow-q', G(d+q, 4), P, Q)
                            else: use('anc-childrow-p', G(d+p, 4), P, Q)
            else:                                    # incomparable
                v = A[m-1]; pa, pb = A[m-1:], B[m-1:]
                if len(pa) >= len(pb): zp, up = pa, pb
                else: zp, up = pb, pa
                sg = side(v, zp[1])                  # reflect so that z is on the right
                z, u = zp[-1], up[-1]; P, Q = pos[u], pos[z]
                k = len(zp) - 1; cs = []
                base = 0
                for i in range(1, k+1):
                    if sg*side(zp[i-1], zp[i]) == 1: base = i-1
                    j = i - base; vb = zp[base]; xb = pos[vb][0]; row_t = pos[zp[i]][1]
                    c = (xb + sg*3, row_t) if j == 1 else (xb + sg*(j+3), row_t)
                    cs.append(c); need(c in D, 'inc:disk-missing')
                xs = [sg*c[0] for c in cs]
                need(all(x < y for x, y in zip(xs, xs[1:])), 'inc:c-increasing')
                need(all(sg*P[0] < x < sg*Q[0] for x in xs), 'inc:c-between')
                st['cases']['inc'] = st['cases'].get('inc', 0) + 1
                need(any(seg_hits(P, Q, c) for c in cs), 'inc:no-hit')

def light_chain(k):
    if k == 0: return ()
    a = light_chain(k-1)
    return (a, path(size(a)+1))

def main(mode, *arg):
    st = dict(cases={}, fail={}, trees=0)
    if mode == 'exh':
        for n in range(1, int(arg[0])+1):
            for T in all_trees(n): certify(T, st); st['trees'] += 1
    elif mode == 'rand':
        seed, count, nmax = map(int, arg); random.seed(seed)
        for _ in range(count):
            certify(random_tree(random.randint(14, nmax), random.choice(['uniform','balanced','skinny','mixed'])), st); st['trees'] += 1
    elif mode == 'family':
        for T in [path(50), path(200), complete(5), complete(7), light_chain(5), light_chain(7), (path(1), light_chain(6)), (light_chain(6), path(200))]:
            certify(T, st); st['trees'] += 1
    print(json.dumps(st))
if __name__ == '__main__': main(*sys.argv[1:])
