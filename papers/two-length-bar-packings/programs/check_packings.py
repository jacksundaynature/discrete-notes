"""Theorem 1 and the steps of Section 3 on examples. Standard library only, integers and fractions only.
S: residue c + a r modulo ab+1; horizontal bars start at residue 0, vertical bars at residue a. Density (a+b)/(ab+1).
V: vertical bars only; the bars of odd columns are shifted by b-1 rows, period 2b-1. Density b/(2b-1).
A failed test stops the program with a nonzero exit status."""
import random
from fractions import Fraction as F
from test_pair import sparse
def need(x,t):
    if not x: raise SystemExit('FAILED: '+t)
def place(H,W,bars,a,b): # bars: (direction, row, column) on the H x W torus
    g=[[None]*W for _ in range(H)]
    for i,(d,r,c) in enumerate(bars):
        for t in range(a if d=='H' else b):
            y,x=(r,(c+t)%W) if d=='H' else ((r+t)%H,c);need(g[y][x] is None,'overlap');g[y][x]=i
    return g
def maximal(g,a,b): # try every place for one more bar
    H,W=len(g),len(g[0])
    return not any(all(g[r][(c+t)%W] is None for t in range(a)) or all(g[(r+t)%H][c] is None for t in range(b)) for r in range(H) for c in range(W))
def density(g): return F(sum(x is not None for r in g for x in r),len(g)*len(g[0]))
def packing_S(a,b):
    q=a*b+1;return q,q,[('H',r,c) for r in range(q) for c in range(q) if (c+a*r)%q==0]+[('V',r,c) for r in range(q) for c in range(q) if (c+a*r)%q==a]
def packing_V(a,b): return 2*b-1,2*a,[('V',(b-1)*(c%2),c) for c in range(2*a)]
def section3(own,bars,H,W): # (right neighbour of an empty cell is covered, every bar has a cell with covered left neighbour)
    cov=lambda r,c:(r%H,c%W) in own
    return all(cov(r,c+1) for r in range(H) for c in range(W) if not cov(r,c)),all(any(cov(r,c-1) for r,c in p) for p in bars)
if __name__=='__main__':
    n=0
    for a in range(2,10):
        for b in range(2,10):
            for f,d in ((packing_S,F(a+b,a*b+1)),(packing_V,F(b,2*b-1))):
                H,W,B=f(a,b);g=place(H,W,B,a,b);need(maximal(g,a,b) and density(g)==d,f'{f.__name__} {a} {b}');need(not maximal(place(H,W,B[1:],a,b),a,b),'control: packing with one bar removed');n+=1
    print('S and V for 2<=a,b<=9:',n,'packings are maximal with the stated density; with one bar removed none is maximal')
    for a in range(2,60):
        for b in range(2,60): need(b*(a*b+1)-(a+b)*(2*b-1)==(b-1)*((a-2)*(b-1)-2),'identity in Section 2')
    print('comparison of S and V: the identity holds for 2<=a,b<60; equality for a,b>=3 only at',[(a,b) for a in range(3,60) for b in range(3,60) if (a-2)*(b-1)==2 or (b-2)*(a-1)==2])
    rng=random.Random(3);n=k=0
    for b in range(2,9):
        for tries in (0,200,1500):
            for _ in range(3):
                H,W=rng.randint(2*b,4*b),rng.randint(4,14);B=[p[1] for p in sparse(2,b,H,W,rng,tries)];own={x for p in B for x in p};need(section3(own,B,H,W)==(True,True),'steps of Section 3');n+=1
                for _ in range(20):
                    N,r0,c0=rng.randint(1,5*b),rng.randrange(H),rng.randrange(W);X=sum(((r0+i)%H,(c0+j)%W) in own for i in range(N) for j in range(N));need((2*b-1)*X>=b*(N*N-3*N),'bound in a square');k+=1
    print('Section 3: both steps hold on',n,'maximal packings for (2,b), 2<=b<=8, and the bound holds in',k,'squares')
    for b in range(2,13):
        H,W,L=packing_V(2,b);B=[[((r+t)%H,c) for t in range(b)] for _,r,c in L];own={x for p in B for x in p}
        need(len(own)==b*W and section3(own,B,H,W)==(True,True),'positive V control')
        B=B[1:];need(section3({x for p in B for x in p},B,H,W)!=(True,True),'control of Section 3')
    print('V for (2,b), 2<=b<=12: stated number of covered cells, both steps of Section 3 hold; control: after one bar is removed a step fails for every b')
