"""usage: extend.py n r h LIST.  LIST = output of "cover n r min h".  Finds all normalized multisets with k>=h without flat allocation.
Such a multiset contains a minimal multiset of LIST without flat allocation; extend these chore by chore.
G(s) = types whose addition keeps 'no allocation' (shrinks when s grows). A normalized superset without allocation uses only G(s)."""
import sys,itertools as I
from fractions import Fraction as F
from scipy.optimize import linprog
from flat import *
n,r,h=int(sys.argv[1]),int(sys.argv[2]),int(sys.argv[3]);types=range(1,(1<<n)-1)
lev={key(n,[int(x) for x in l.split()[1:]]) for l in open(sys.argv[4]) if l[:1]=='X'};print('start',len(lev))
memo={}
def nodet(s):
    s=tuple(sorted(t for t in set(s) for _ in range(min(s.count(t),n))));k=key(n,s)
    if k not in memo:memo[k]=not flat(z(n,k),r,n)
    return memo[k]
def farkas(s,G,cost=None):
    """None if a normalized multiset >= s using beyond s only types of G is not excluded; else integers y (one per agent, sum 0) with
    y.t>=0 for all t in G and y.deg(s)>0 : then y.deg stays >0, but a normalized multiset has y.deg = k*sum(y) = 0.  Checked in integers."""
    d=[sum(t>>i&1 for t in s) for i in range(n)];v=lambda t:[t>>i&1 for i in range(n)]
    q=linprog([-F for F in d],A_ub=[[-x for x in v(t)] for t in G] or None,b_ub=[0]*len(G) or None,A_eq=[[1]*n],b_eq=[0],bounds=(-1,1),method='highs-ds')
    if q.fun>-1e-7:return None
    for D in(1,2,3,4,5,6,7,8,9,10,11,12,24,60,120,420,840,2520):
        y=[round(x*D) for x in q.x]
        if sum(y)==0 and all(sum(p*x for p,x in zip(y,v(t)))>=0 for t in G) and sum(p*x for p,x in zip(y,d))>0:return y
    raise ArithmeticError((s,G))
cap=lambda s:key(n,tuple(sorted(t for t in set(s) for _ in range(min(s.count(t),n)))))
lev={cap(s) for s in lev};seen=set(lev);reg_found={};L=cut=rays=0
while lev:
    nx=set()
    for s in lev:   # s: multiplicities capped at n; a type with multiplicity n stands for 'n or more'
        d=[sum(t>>i&1 for t in s) for i in range(n)]
        if len(set(d))==1:reg_found.setdefault(d[0],set()).add(s)
        G=[t for t in types if nodet(s+(t,))];C=[t for t in G if s.count(t)>=n]
        if farkas(s,G):cut+=1;continue
        y=farkas(s,C)
        if y is None:
            if C:
                rays+=1;print('ray',s,C)
            B=[t for t in G if t not in C]      # normalized already (C empty): any further chore
        else:B=[t for t in G if sum(y[i] for i in range(n) if t>>i&1)<0]   # one of these must be added
        for t in B:
            u=cap(s+(t,))
            if u not in seen:seen.add(u);nx.add(u)
    L+=1;print('level',L,'nodes',len(nx),'cut',cut,'rays',rays,'normalized so far',{k:len(v) for k,v in reg_found.items()},flush=True);lev=nx
print('finished; rays',rays,'; normalized instances without a single allocation, by k:',{k:len(v) for k,v in reg_found.items()})
