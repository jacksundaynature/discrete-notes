"""Uniform inverse-image certificate. No bound on p."""
from bits import p, k, t, x, affine

a, b = 0, 1
n = 2*p
m = n-4
valid = (p >= 6) & (x < 3*p)
checks = 0


def require(domain, conclusion, name):
    global checks
    bad = valid & domain & ~conclusion
    if any(bad.out):
        paths = [(0, 0, 0, 0)]
        depths = [0]
        for i, row in enumerate(bad.rows):
            if bad.out[i]:
                raise ValueError(name, paths[i])
            for d, j in enumerate(row):
                if j == len(paths):
                    h = depths[i]
                    depths.append(h+1)
                    paths.append(tuple(u+((d>>(3-r))%2)*(2**h) for r, u in enumerate(paths[i])))
    checks += 1


def pre(S, letter):
    # Original transitions. Default at an unmatched end is a loop.
    if letter == a:
        return ((x.iseq(0) & S.at(t, 0)) |
                ((x >= 1) & (x <= n) & x.odd() & S.at(t, x+1)) |
                ((x >= 2) & (x < n) & ~x.odd() & S.at(t, x-1)) |
                (x.iseq(n) & S.at(t, n+1)) |
                (x.iseq(n+1) & S.at(t, 3)) |
                pairs(S, n+2, ~x.odd()))
    return (((x < n) & ~x.odd() & S.at(t, x+1)) |
            ((x < n) & x.odd() & S.at(t, x-1)) |
            (x.iseq(n) & S.at(t, 2)) |
            pairs(S, n+1, x.odd()))


def pairs(S, lo, up):
    return (x >= lo) & ((~up & S.at(t, x-1)) |
                        (up & (x < 3*p-1) & S.at(t, x+1)) |
                        (up & x.iseq(3*p-1) & S))


def guess(seed, first, legal):
    # Candidate sets only. Every successor is verified by pre().
    # Unfold the two paths and take the phase on the main cycle.
    same = ~(x+t+first).odd()
    main = (x < n) | (x.iseq(n) & same)
    z = t-x-1
    v = t+x-4*p-3
    w = t+n-4-x

    def phase(y):
        result = legal & (y < 0) & (y >= -4) & seed.at(0, -1*y-1)
        for j in range(3):
            u = y-j*(n+4)
            result = result | (legal & (u >= 0) & (u <= n) & seed.at(0, u))
            result = result | (legal & (u > n) & (u < n+4) & seed.at(0, n+3-u))
        return result

    def outside(y):
        return (legal & (y < (-1)*p-3) & seed.at(0, 4*p+3+y)) | (
            legal & (y >= (-1)*p-3) & (y < -4) & seed.at(0, n-4-y)) | (
            (y >= -4) & phase(y))

    return ((main & same & phase(x+t)) |
            (main & ~same & ((legal & (z < 0) & seed.at(0, x-t)) |
                             ((z >= 0) & phase(z)))) |
            (~main & ~same & outside(v)) | (~main & same & outside(w)))


def block(i):
    return ((~x.odd() & ((x < 2*i) | x.iseq(n) | (x >= 4*p+4-2*i))) |
            (x.odd() & (x.iseq(1) | ((x >= n+5-2*i) & (x < n)) |
                        ((x > n) & (x <= n+2*i-5)))))


class Chain:
    def __init__(self, name, dom, base, first, length, seed):
        self.name, self.dom, self.base = name, dom, base
        self.first, self.h = first, affine(length)
        self.S = guess(seed, first, valid & dom & (t <= self.h))
        require(dom, self.h >= 1, name+' length')
        require(dom, ((self[0] & seed) | (~self[0] & ~seed)), name+' start')
        for c in (a, b):
            where = dom & (t < self.h) & ~(t+first+c).odd()
            nxt = self[t+1]
            inv = pre(self.S, c)
            require(where, ~(inv & ~nxt), name+' forward inclusion')
            require(where, ~(nxt & ~inv), name+' reverse inclusion')
        self.special = {}
        chains.append(self)

    def __getitem__(self, i):
        return self.S.at(i, x)

    def link(self, i, dest, j):
        # Override the other letter at a nonzero position.
        i, j = affine(i), affine(j)
        require(self.dom, (i >= 1) & (i <= self.h) & (j >= 0) & (j <= dest.h)
                & dest.dom & (dest.base+j <= self.base+i+1), self.name+' link')
        require(self.dom, ~self.used(i), self.name+' unique')
        self.special[i] = (dest, j)

    def external(self, i):
        # Handled across stages, or the full vertex itself.
        i = affine(i)
        require(self.dom, (i >= 1) & (i <= self.h) & ~self.used(i),
                self.name+' external position')
        self.special[i] = None

    def used(self, time):
        answer = p < 0
        for i in self.special:
            answer = answer | i.iseq(time)
        return answer

    def fork(self, name, i, length, first):
        child = Chain(name, self.dom, self.base+i, first, length, self[i])
        require(self.dom, ~(affine(i)+self.first+first-1).odd(), name+' direction')
        self.link(i, child, 1)
        return child

    def close(self, dest, j):
        # Continuation after the alternating run.
        j = affine(j)
        require(self.dom, dest.dom & (j >= 0) & (j <= dest.h)
                & (dest.base+j <= self.base+self.h+1), self.name+' exit cost')
        for c in (a, b):
            require(self.dom & ~(self.h+self.first+c).odd(),
                    ~pre(self[self.h], c) | dest[j], self.name+' exit')

    def repeats(self):
        for c in (a, b):
            repeat = self.dom & (t >= 1) & (t <= self.h) & (t+self.first+c).odd()
            require(repeat & ~self.used(t), ~pre(self.S, c) | self[t-1],
                    self.name+' default')
            for i, target in self.special.items():
                if target is None:
                    continue
                dest, j = target
                require(repeat & t.iseq(i), ~pre(self.S, c) | dest[j],
                        self.name+' to '+dest.name)

    def omit(self, point, at=None):
        end = self.h if at is None else at
        require(self.dom, (affine(point) >= 0) & (affine(point) < 3*p)
                & ~self.S.at(end, point), self.name+' proper')


def stage(i, dom, size):
    # i is a case index. In case 0 k is unused so D[2] can
    # be reused in case 1. Cases 3 and 4 share k=p-1 for tails.
    global chains
    chains = []
    seed = x.iseq(2) if i == 0 else pre(block(p-1 if i == 4 else k-1), a)
    T = Chain('T', dom, 0, b, size, seed)
    if i < 4:
        target = block(0 if i == 0 else k)
        require(dom, ~(T[size] & ~target), 'endpoint subset')
        require(dom, ~(target & ~T[size]), 'endpoint superset')
        if i == 0:
            try:
                require(dom, ~(target & ~T[size-1]), 'short endpoint')
            except ValueError as exc:
                if exc.args[0] != 'short endpoint':
                    raise
                print('Rejected shortened T_0 endpoint at (p,k,t,x) =', exc.args[1])
            else:
                raise AssertionError('accepted a false endpoint')
        T.omit(3)
    if i > 0:
        require(dom, ~pre(seed, a) | block(p-1 if i == 4 else k-1), 'incoming a twice')
    if i == 0:
        require(dom, ~pre(T[size], b) | x.iseq(0), 'T0 exit')
        T.external(size)
        Z = Chain('Z', dom, 0, a, m, x.iseq(3))
        Z.link(1, T, 1)
        require(dom, ~pre(Z[m], a) | x.iseq(n+2), 'Z exit')
        Z.omit(0)
    if i in (1, 2, 3):
        r = p-k
        A = T.fork('A', m, {1:n-5, 2:2*r-1, 3:n-1}[i], a)
        B = T.fork('B', m+1, p-2 if i == 1 else 2*r, b)
        A.link(1, B, 1)
        A.close(T, {1:m+1, 2:n-1, 3:n-5}[i])
        if i == 1:
            B.close(B, B.h)
        else:
            B.close(T, n-1)
        A.omit(1 if i == 3 else 0)
        B.omit(0)
        if i == 3:
            late(A, T)
    if i < 4:
        if i > 0:
            T.close(T, n)
            T.external(size)
        C = T.fork('C', m+2, n-3 if i < 2 else 2*(p-k)+1, a)
        D = T.fork('D', m+3, p+1 if i == 0 else p-k+1, b)
        C.link(1, D, 1)
        if i == 0:
            require(dom, ~pre(C[C.h], b) | x.iseq(n+1), 'C exit')
            global earlier
            earlier = D[2]
            D.close(D, p-3)
        else:
            if i == 1:
                require(dom, ~pre(C[C.h], b) | earlier, 'C to earlier D')
            else:
                C.close(T, n-1)
            D.close(D, D.h)
        C.omit(0)
        D.omit(0)
    else:
        finish(T)
    for chain in chains:
        chain.repeats()
    print(i, ' '.join(c.name for c in chains), 'cumulative checks', checks)


def late(A, T):
    global tails
    R = A.fork('R', n-1, n, a)
    Y = R.fork('Y', n-3, p, a)
    V = R.fork('V', n-2, p, b)
    V.external(1)
    R.link(1, T, n-1)
    Y.link(1, V, 1)
    R.omit(1)
    Y.omit(p-2)
    V.omit(p-1)
    # Relative to the last stage start, R[0] has label m+2-n.
    tails = [(R[n], a, 3), (V[1], b, 1),
             (Y[p], (p.odd()), p-1), (V[p], ~p.odd(), p)]


def finish(T):
    # E, I, O encode the three consecutive a steps after T[m].
    E = Chain('E', T.dom, m, a, 1, T[m])
    T.link(m, E, 1)
    H = Chain('H', T.dom, m, b, n, T[m])
    J = Chain('J', T.dom, m+1, b, n-5, E[1])
    I = Chain('I', T.dom, m+1, a, 1, E[1])
    O = Chain('O', T.dom, m+2, a, 1, I[1])
    F = Chain('F', T.dom, m+3, b, n-2, O[1])
    G = Chain('G', T.dom, m+3+n-2, a, n, F[n-2])
    E.link(1, I, 1)
    I.link(1, O, 1)
    O.link(1, I, 1)
    H.link(1, I, 1)
    J.link(1, E, 1)
    I.close(H, 1)
    H.close(F, n-3)
    J.close(F, 1)
    W = H.fork('W', 2, 1, a)
    K = H.fork('K', 3, 1, b)
    W.link(1, K, 1)
    W.close(H, 3)
    K.close(K, 1)
    F.link(m, H, n-1)
    F.link(m+1, H, n)
    F.link(n-2, G, 1)
    F.close(H, 4)
    P = G.fork('P', n-3, 2, a)
    U = G.fork('U', n-2, 1, b)
    P.link(1, U, 1)
    G.link(n-1, G, n)
    G.external(n)
    require(T.dom, G[n], 'full')
    for chain, missing in [(T, 1), (O, 2), (F, 3), (H, 5), (J, 4),
                           (W, 0), (K, 0), (P, n-2), (U, n+2)]:
        chain.omit(missing)
    G.omit(n, n-1)
    for S, letter, j in tails:
        for c in (a, b):
            if type(letter) is int:
                if letter != c:
                    continue
                where = T.dom
            else:
                where = letter if c else ~letter
            require(T.dom & where, ~pre(S, c) | H[j], 'tail to H')


if __name__ == '__main__':
    stage(0, p >= 6, n)
    stage(1, k.iseq(1), n)
    stage(2, (k >= 2) & (k <= p-2), n+2*k-2)
    stage(3, k.iseq(p-1), n+2*k-2)
    stage(4, k.iseq(p-1), m)
    print('All symbolic checks passed')
