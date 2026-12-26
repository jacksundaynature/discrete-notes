# (B) |D_i u D_j|<=n-1 for all pairs: explicit lottery with all marginals 1/n.  (N2) n=2: explicit.  (A) m<=n: random injection.
import random,sys
from fractions import Fraction as F
from scipy.optimize import linprog
from one_rich import rnd
random.seed(195)
def fair(n,D,B):  # definition, item by item. B[j] = set of chores
    c=lambda i,X:len(D[i]&X)
    for i in range(n):
        for e in B[i]:
            v=c(i,B[i]-{e})
            if any(v>c(i,B[j]) or v>c(j,B[j]) for j in range(n) if j!=i):return False
    return True
def lottery(n,D):
    m=max(max(d) for d in D)+1;Y=[]
    for l in range(n):
        y=[[F(0)]*n for _ in range(m)]
        for e in range(m):
            De=[j for j in range(n) if e in D[j]]
            for j in range(n):
                if j!=l and (e in D[l] or e in D[j]):y[e][j]=F(1,n-1)
            y[e][l]=1-sum(y[e])
        Y.append(y)
    return m,Y
ok=skip=ctl=samp=0
while ok<1500:
    n=random.randint(3,8);D=rnd(n);m,Y=lottery(n,D)
    good=all(len(D[i]|D[j])<=n-1 for i in range(n) for j in range(i))
    cap=all(sum(Y[l][e][j] for e in range(m))<=1 for l in range(n) for j in range(n) if j!=l)
    assert cap==good
    if not good:skip+=1;continue
    ok+=1
    for l in range(n):
        for e in range(m):
            assert min(Y[l][e])>=0 and sum(Y[l][e])==1 and (e not in D[l] or Y[l][e][l]==0)
    assert all(sum(Y[l][e][j] for l in range(n))==1 for e in range(m) for j in range(n))
    # extreme points of the transport polytope at time l with the support of Y: integral and fair
    l=random.randrange(n);sup=[(e,j) for e in range(m) for j in range(n) if Y[l][e][j]>0]
    s=linprog([random.random() for _ in sup],A_eq=[[a==e for a,_ in sup] for e in range(m)],b_eq=[1]*m,A_ub=[[b==j for _,b in sup] for j in range(n) if j!=l],b_ub=[1]*(n-1),bounds=(0,1),method='highs-ds')
    assert s.status==0 and all(min(abs(x),abs(x-1))<1e-7 for x in s.x)
    B=[set() for _ in range(n)]
    for (e,j),x in zip(sup,s.x):
        if x>.5:B[j].add(e)
    assert fair(n,D,B);samp+=1
    # control: move a free chore of l to an agent with a costly single
    h=[j for j in range(n) if j!=l and B[j] and B[j]<=D[j]]
    fr=[(e,j) for j in h for e in B[l] if e not in D[j]]
    if fr:
        e,j=fr[0];B[l].discard(e);B[j].add(e);ctl+=not fair(n,D,B)
print('B: instances',ok,'(hypothesis false, skipped:',skip,') sampled allocations fair',samp,'control unfair',ctl)
c=0
for a in range(1,2):
  for p in range(1,6):
    for s in range(6):
        u={0};P1=set(range(1,1+p));P2=set(range(10,10+p));Sh=set(range(20,20+s)) # P1 free for 1 only, P2 free for 2 only
        D=[u|P2,u|P1];d={1};A1=u|(P1-d)|Sh;A2=d|P2
        assert fair(2,D,[A1,A2]) and len(D[0]&A1)==1==len(D[1]&A2) and len(D[0]&A2)>=1 and len(D[1]&A1)>=1;c+=1
print('n=2 explicit:',c)
