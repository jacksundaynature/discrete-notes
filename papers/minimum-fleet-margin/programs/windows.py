"""Checks with literal words and independent shifts. Run without -O."""
from collections import Counter
from itertools import combinations, product
from math import comb
import sys
from pathlib import Path

F = """22222 02222 20222 00122 22022 02022 20022 00322
22102 02101 20101 00102 22302 02302 20302 00302
22110 02120 20120 00110 22320 02320 20320 00320
22130 02103 20103 00130 22300 02300 20300 00300""".split()
H = """22222 02221 20221 00222 22022 02011 20011 00022
22102 02201 20201 00102 22302 02031 20031 00301
22220 02113 20113 00220 22020 02323 20313 00020
22200 02133 20233 00100 22000 01303 20033 03303""".split()


def simple(d):
    return [''.join(w) for w in product('02', repeat=d)]


def check(code, require_mixed=True):
    d = len(code[0])
    assert len(code) == len(set(code)) == 2**d, 'repetition'
    assert all(len(w) == d and set(w) <= set('0123') for w in code), 'alphabet'
    for a, b in combinations(code, 2):
        assert any(abs(int(u)-int(v)) == 2 for u, v in zip(a, b)), 'pair'
    if require_mixed:
        assert any(len(set(col)) > 2 for col in zip(*code)), 'simple'


def scores(code):
    d = len(code[0])
    # Bit p represents the p-th word. Intersect the allowed sets per window.
    masks = [[sum(1 << p for p, w in enumerate(code) if e <= int(w[i]) <= e+2)
              for e in (0, 1)] for i in range(d)]
    values = [(1 << len(code))-1]
    for pair in masks:
        values = [v & mask for v in values for mask in pair]
    return [bin(v).count('1') for v in values]


def comparison(values, opponent):
    c = Counter((a > b)-(a < b) for a in values for b in opponent)
    return c[1], c[-1], c[0]


def margin(code, require_mixed=True):
    check(code, require_mixed)
    a = scores(code)
    d = len(code[0])
    assert sum(a) == 3**d
    w, l, _ = comparison(a, scores(simple(d)))
    return w-l


def flip(m, ell, n):
    cycle = [(i, j) for i in range(ell) for j in range(m) for _ in range(2**j)]
    code = []
    for p in simple(n):
        i, j = cycle[p.count('0') % len(cycle)]
        for word in simple(m*ell):
            a = list(word)
            a[i*m+j] = '2'
            if ''.join(a) == '2'*(i*m)+'0'*j+'2'*(m*ell-i*m-j):
                a[i*m+j] = {'0':'1', '2':'3'}[word[i*m+j]]
                word = ''.join(a)
            code.append(p+word)
    return code


def by_change(m, ell, n):
    cycle = [(i, j) for i in range(ell) for j in range(m) for _ in range(2**j)]
    d = n+m*ell
    answer = 0
    for k in range(n+1):
        for x in product(range(2), repeat=m*ell):
            change = 0
            for t in range(k+1):
                i, j = cycle[t % len(cycle)]
                if all(x[i*m:i*m+j]):
                    change += comb(k,t)*(1-2*x[i*m+j])
            v = 2**(k+sum(x)) + change
            answer += comb(n,k)*sum(comb(d,r)*((v>2**r)-(v<2**r))
                                    for r in range(d+1))
    return answer


def run():
    paper = (Path(__file__).resolve().parents[1]/'paper.md').read_text()
    blocks = [part.split('```')[0].split() for part in paper.split('```text')[1:]]
    assert blocks == [F,H], 'printed codes'
    for code in (F,H):
        check(code)
        print("scores", *scores(code))
    a = scores(F)
    c = scores(simple(5))
    print("wins losses draws", *comparison(a, c))
    print("unweighted", *comparison(a, [2**r for r in range(6)]))
    A = []
    for r in range(6):
        w, l, _ = comparison(a, [2**r])
        u, v, _ = comparison(c, [2**r])
        A.append(w-l-u+v)
    print("A", *A)
    assert A == [0,2,5,-4,-5,-1]
    assert comparison(a, c) == (466,472,86)
    assert comparison(a, [2**r for r in range(6)]) == (89,92,11)
    h = scores(H)
    for s in range(6):
        group = [v for v,b in zip(h,c) if b == 2**s]
        print("zeros",s,"scores",*sorted(group))
    for d in range(5,10):
        n = d-5
        w0,w1,w2 = [comb(2*d-5,n+i) for i in range(3)]
        core = [p+w for p in simple(n) for w in F]
        face = [w for w in simple(d) if w[:n]!='2'*n]+['2'*n+w for w in H]
        r, t = margin(core), margin(face)
        print("d",d,"product",r,"face",t)
        assert r == -w0-3*w1+w2
        assert t == -w0-2*w1-3*w2+5*comb(d,3)+4*comb(d,2)
    cases = [(1,1,2),(2,1,1),(2,2,2),(2,2,3),(3,1,4),(2,3,2)]
    for args in cases:
        val = margin(flip(*args), args[0] >= 2)
        assert val == by_change(*args)
        print("flip",*args,"margin",val)


if __name__ == '__main__':
    assert __debug__
    bad = {'simple': simple(5), 'repetition': [F[1]]+F[1:],
           'pair': ['12222']+F[1:]}
    if len(sys.argv)==2:
        check(bad[sys.argv[1]])
    else:
        run()
