"""Independent check: expected ranges by listing all paths, exact rationals. No code shared with the other programs."""
from fractions import Fraction as F
from itertools import product, combinations_with_replacement
import random
random.seed(5)
def ranges(C,t):
    n=len(C); d=[sum(r) for r in C]; S=sum(d); out={}
    for path in product(range(n),repeat=t+1):
        w=F(d[path[0]],S)
        for a,b in zip(path,path[1:]):
            w*=F(C[a][b],d[a])
            if not w: break
        if w: k=frozenset(path); out[k]=out.get(k,0)+w
    return out
def split_minus_single(C,ts):
    laws=[ranges(C,t) for t in ts]; one=sum(w*len(k) for k,w in ranges(C,sum(ts)).items())
    joint={frozenset():F(1)}
    for l in laws:
        new={}
        for k,w in joint.items():
            for k2,w2 in l.items(): new[k|k2]=new.get(k|k2,0)+w*w2
        joint=new
    return sum(w*len(k) for k,w in joint.items())-one, laws
C=[[0,20000,0,20000],[20000,100,0,0],[0,0,0,3],[20000,0,3,0]]
gap,l=split_minus_single(C,(2,1)); three=ranges(C,3); D=[]
for v in range(4):
    av=lambda L: sum(w for k,w in L.items() if v not in k)
    D.append(av(three)-av(l[0])*av(l[1]))
print('example: D_v =',[str(x) for x in D]); print('sum',float(sum(D)),'= gap',gap==sum(D),' D_0<0',D[0]<0,D[0]==F(-6762940000,432151571189786409))
ok=D[0]<0 and gap==sum(D) and gap>0
m=None;cnt=0
for n in (2,3,4):
    for _ in range(60):
        C=[[0]*n for _ in range(n)]
        for i in range(n):
            for j in range(i,n): C[i][j]=C[j][i]=random.choice([0,0,1,1,2,7,50])
        for i in range(n-1): C[i][i+1]=C[i+1][i]=max(1,C[i][i+1])
        for ts in ((2,1),(1,1,1),(4,1),(2,3),(2,2,1),(1,0,2)):
            if n==4 and sum(ts)>3: continue
            g,_=split_minus_single(C,ts); cnt+=1; ok&=g>=0; m=g if m is None else min(m,g)
print('random chains x splits',cnt,'min gap',m)
# control: a non-reversible chain (deterministic 3-cycle, half lazy) with (3,3) must fail
def nonrev(ts):
    n=3
    def law(t):
        o={}
        for x in range(n):
            for st in product((0,1),repeat=t):
                p=[x]
                for a in st:p.append((p[-1]+a)%n)
                k=frozenset(p);o[k]=o.get(k,0)+F(1,n*2**t)
        return o
    a,b=law(ts[0]),law(ts[1]); return sum(w*u*len(k|j) for k,w in a.items() for j,u in b.items())-sum(w*len(k) for k,w in law(sum(ts)).items())
c=nonrev((3,3)); print('control, non-reversible (3,3):',c); ok&=c<0
print('ALL OK' if ok else 'FAILED'); raise SystemExit(0 if ok else 1)
