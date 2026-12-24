"""The packings of Section 6 of paper.md: n = r m^2+4m+r-5, a = (1,m-1,m), 2r+1 classes of bars.  Checked in Z_n from the definition, standard library only.
Also: the comparison with 2m/(m^2+1) for all r<=200, m<=200 (exact), and a control (one class deleted).
usage: check_family.py ../data/family.json"""
import sys,json
from fractions import Fraction as F
ok=True
def check(m,n,a,B):
    c=[(s+t*a[i])%n for i,s in B for t in range(m)];S=set(c)
    return len(S)==len(c), all(any((x+t*q)%n in S for t in range(m)) for q in a for x in range(n))
L=json.load(open(sys.argv[1]))
for x in L:
    r,m,n,a,B=(x[k] for k in ('r','m','n','a','bars'));d,mx=check(m,n,a,B);ctl=[check(m,n,a,B[:q]+B[q+1:])[1] for q in range(len(B))]
    dens=F(len(B)*m,n);pl=F(2*m,m*m+1);good=d and mx and not any(ctl) and n==r*m*m+4*m+r-5 and a==[1,m-1,m] and len(B)==2*r+1;ok&=good
    print('r',r,'m',m,'n',n,'density',dens,'= %.5f'%dens,'2m/(m^2+1) = %.5f'%pl,'below' if dens<pl else 'above','disjoint',d,'maximal',mx,'maximal after deleting a class',any(ctl))
cmp=all((F((2*r+1)*m,r*m*m+4*m+r-5)<F(2*m,m*m+1))==(2<=m<=6) for r in range(1,201) for m in range(2,201));ok&=cmp and len(L)==11
print('below 2m/(m^2+1) exactly for 2<=m<=6, tested for 1<=r<=200, 2<=m<=200:',cmp);sys.exit(0 if ok else 1)
