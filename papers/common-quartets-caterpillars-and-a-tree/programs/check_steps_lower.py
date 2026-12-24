#!/usr/bin/env python3
"""Every step of the proof of the lower bound, on ALL common agreement sets Y (size >= 4) of the built tree and orders (of random 44-leaf restrictions when it is large).
Y is split by the outermost coordinate.  If Y meets two coordinates:  (1) a coordinate with two or more leaves of Y is an end of the
outer order among the coordinates met;  (2) no coordinate has three leaves of Y;  (3) the coordinates in T0 are at most m-3;
(4) a doubled end coordinate means z (or z') on that side is not in Y;  (5) |Y| <= m-1.
Control: all levels get the same type (+,...,+): (2) and (5) must fail."""
import itertools,sys,random
sys.argv=[sys.argv[0],'']; import importlib.util,os
src=open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'check_lower.py')).read().split("for m,k in(")[0]
exec(src)
def leaves(t,p=''):
    if isinstance(t[0],int): return [(t,p)]
    return leaves(t[0],p+'0')+leaves(t[1],p+'1')
def study(m,k,same=False,sub=0,seed=0):
    q=2**(k-2); L=leaves(build(m,q)); full=len(L); L=sorted(random.Random(seed).sample(L,sub)) if sub else L; n=len(L); ty=[(1,)*(k-1) if same else (1,)+e for e in itertools.product((1,-1),repeat=k-2)]
    O=[]
    for i in range(k-1):
        ix=sorted(range(n),key=lambda a:tuple(ty[j][i]*c for j,c in enumerate(L[a][0]))); pos=[0]*n
        for r,a in enumerate(ix): pos[a]=r
        O.append(pos)
    def cp(a,b):
        x,y=L[a][1],L[b][1]; r=0
        while r<min(len(x),len(y)) and x[r]==y[r]: r+=1
        return r
    C=[[cp(a,b) for b in range(n)] for a in range(n)]
    def split(a,b,c,d):
        s=[C[a][b]+C[c][d],C[a][c]+C[b][d],C[a][d]+C[b][c]]; return s.index(max(s))
    def osplit(o,Q):
        s=sorted(Q,key=o.__getitem__); i=s.index(Q[0]); return Q.index(s[i^1])-1
    good={Q for Q in itertools.combinations(range(n),4) if all(osplit(o,Q)==split(*Q) for o in O)}
    n0=max(l[0][0] for l in leaves(build(m,q))); st=dict(sets=0,mixed=0,doubled=0,bad1=0,bad2=0,bad3=0,bad4=0,bad5=0); big=0
    level=list(good)
    while level:
        for Y in level:
            st['sets']+=1; big=max(big,len(Y)); st['bad5']+=len(Y)>m-1; cnt={}
            for y in Y: cnt[L[y][0][0]]=cnt.get(L[y][0][0],0)+1
            if len(cnt)<2: continue
            st['mixed']+=1; lo,hi=min(cnt),max(cnt); d=[x for x in cnt if cnt[x]>1]; st['doubled']+=bool(d)
            st['bad1']+=any(x not in(lo,hi) for x in d); st['bad2']+=any(cnt[x]>2 for x in d); st['bad3']+=sum(0<=x<n0 for x in cnt)>m-3
            st['bad4']+=(cnt[lo]>1 and lo<0) or (cnt[hi]>1 and hi==n0)
        nxt=[]
        for Y in level:
            for z in range(Y[-1]+1,n):
                if all(t+(z,) in good for t in itertools.combinations(Y,3)): nxt.append(Y+(z,))
        level=nxt
    print(('CONTROL same types ' if same else '')+f'm {m} k {k} leaves {full}'+(f' random {n} of them' if sub else '')+f' largest {big}',st,flush=True)
for m,k in((4,3),(5,3),(4,4),(4,5)): study(m,k)
for sd in range(4): study(6,3,False,44,sd); study(5,4,False,44,sd); study(7,3,False,44,sd)
study(5,3,True); study(4,4,True)
print('\n m  q=2^(k-2)   new lower bound x_q+1      kappa_k(m)              p_(m-3)^q+1        p_(m-1)^q+1')
for m in range(4,10):
    for q in(1,2,4,8):
        x=pell(m-1)
        for _ in range(q-1): x=pell(m-3)*x+2
        a=m-3; print(f'{m:2d} {q:3d} {x+1:28d} {a**(2*q-1)*(a+4*q)+1:22d} {pell(m-3)**q+1:22d} {pell(m-1)**q+1:24d}  larger:','x' if x>a**(2*q-1)*(a+4*q) else 'kappa' if x<a**(2*q-1)*(a+4*q) else 'equal')
