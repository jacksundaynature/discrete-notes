"""Definition-level and negative controls. Small spaces only."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations, product
from math import comb, factorial, prod
from bounds import cores, gaussian, mu

def span(vectors):
    space = {0}
    for x in vectors:
        space |= {x ^ t for t in space}
    return frozenset(space)

def count(S, r):
    return sum(len(span(B)) == 2**r for B in combinations(S, r))

def via_hyperplanes(S, r):
    # Count sets not contained in any hyperplane by subspace inversion.
    V = range(2**r)
    flats = {frozenset([0])}
    total = 0
    for i in range(r+1):
        assert len(flats) == gaussian(r,i)
        total += (-1)**(r-i)*mu(r-i)*sum(comb(len(U & S), r) for U in flats)
        if i < r:
            flats = {span(list(U)+[v]) for U in flats for v in V if v not in U}
    return total

def core_test():
    for k in range(1, 5):
        for j in range(1,k+1):
            matrices = 0
            for cols in product(range(1, 2**j), repeat=k):
                if all(len(span(cols[:i]+cols[i+1:])) == 2**j for i in range(k)):
                    matrices += 1
            assert matrices == cores(k,j)*prod(2**j-2**i for i in range(j))
    print("core counts verified through length 4")
    # The three points of a binary line have top multiplicity two.
    coefficient = sum((-1)**len(I) for k in range(4)
                      for I in combinations([1,2,3],k) if len(span(I))==4)
    assert coefficient == 2 and coefficient > gaussian(2,2)
    print("control rejected: one per flat", coefficient)
    # A rank-two system with two disjoint rows of length three.
    D = [0,1,2,4]
    bad = sum(x^y not in D for x,y in product(D,repeat=2))
    fail = sum(x^y not in D or z^w not in D for x,y,z,w in product(D,repeat=4))
    assert F(fail,4**4) > F(bad,4**2)
    print("control rejected: rank used as free dimension", F(fail,256), F(bad,16))

def matrices(r, D):
    N, L = 2**r, 2**r//len(D)
    # Character formula with full matrices, no stripping or estimates.
    h = [0]+[sum((-1)**(bin(x & t).count('1')) for x in D)
             for t in range(1,N)]
    total = F(0)
    for k in range(r+1):
        J = prod(N-2**i for i in range(k))
        by_rank = Counter()
        for columns in product(range(1,N), repeat=k):
            j = len(span(columns)).bit_length()-1
            by_rank[j] += prod(h[x] for x in columns)
        total += F(comb(r,k)*(-1)**k, (N-len(D))**k)*sum(
            F((-1)**j * mu(j) * value, prod(N-2**i for i in range(j)))
            for j,value in by_rank.items())
    return total * F(N-len(D),N)**r * prod(N-2**i for i in range(r))/factorial(r)

def multiple(r,c):
    n = 2**r-2**(r-c)
    M = 2**(r-1)-1
    def H(v, forced):
        def f(x):
            return x*(v-x)**(r-2)
        # Transfer from a class of size >= 3 to one of size <= 1.
        assert min(f(1),f(2)-f(1)) > max(f(i)-f(i-1) for i in range(3,v+1))
        p = int(forced)
        ones = 2*M-v+p
        assert 0 <= ones <= M-p
        optimum = p*f(3)+ones*f(1)+(M-p-ones)*f(2)
        if r > 6:
            return optimum
        # Dynamic program over positive entries, allowing any number of padded zeros.
        dp = {(0,False):0}
        for _ in range(M):
            nxt = {}
            for (used,flag), score in dp.items():
                for w in range(v-used+1):
                    key = (used+w,flag or w>=3)
                    nxt[key] = max(nxt.get(key,0),score+w*(v-w)**(r-2))
            dp = nxt
        assert optimum == max(value for (s,flag),value in dp.items() if s==v and (flag or not forced))
        return optimum
    W = n-1
    full, repeated, forced = H(W,False), H(W-1,False), H(W,True)
    U = F(prod(2**(r-2)-2**i for i in range(r-2)),(2**(r-2)-1)**(r-2))
    upper = U*max((n-u)*full + u*repeated - max(0, n-u-(2**r-1-n+u//2))*(full-forced)
                  for u in range(2,n+1))
    if c == r-1:
        target = prod(2**r-2**i for i in range(r)) * F(n+1-r,n+1)
    else:
        target = via_hyperplanes(set(range(2**(r-c),2**r)),r)*factorial(r)
    return upper/target

def main():
    core_test()
    V = set(range(1,16))
    distribution = Counter(count(V-set(A),4) for A in combinations(V,3))
    assert distribution == {312:35,304:420}
    print("rank four, three deletions",sorted(distribution.items()))
    for r,c,target,moved in [(4,2,312,304),(5,2,21504,21184),(5,3,48384,None)]:
        d = 2**(r-c)
        S = set(range(d,2**r))
        assert via_hyperplanes(S,r) == count(S,r) == target
        if moved is not None:
            T = (S-{d}) | {d-1}
            assert count(T,r) == via_hyperplanes(T,r) == moved < target
            if r == 4:
                for A in (S,T):
                    assert matrices(r,set(range(16))-A) == count(A,r)
        print("binary",r,c,target,"one exchange",moved)
    for r,c in [(4,2),(5,2),(5,3),(6,2)] + [(r,r-1) for r in range(3,13)]:
        ratio = multiple(r,c)
        assert (ratio < 1) == (r <= 5 or (c==r-1 and r<=11)) and ratio != 1
        print("parallel bound",r,c,ratio)
    print("control rejected: parallel bound in rank six at c=2 and rank twelve at c=11")

if __name__ == '__main__':
    main()


