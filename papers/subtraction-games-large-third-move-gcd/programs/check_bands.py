"""Steps (1) to (3) of the proof of Theorem 1.4, for the final rows (H) with kinks, all r with gcd(a,b,r)=1, delta>=1. usage: check_bands.py hmin hmax"""
import sys
from collections import Counter
from rowlib import *
C=Counter(); ex={}
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok: ex.setdefault(k,x)
for h in range(int(sys.argv[1]),int(sys.argv[2])+1):
    for a in range(1,(h+1)//2):
        b=h-a; d=delta(a,b)
        if not d: continue
        for r in range(h):
            if gcd(gcd(a,b),r)>1: continue
            T=min(h+8,40); c=(T+4)*h+r; Y=rows(seq(a,b,c,(T+1)*c),c,h,T); K=kinks(Y[T],a,h)
            if Y[T]!=Y[T-1] or not K: continue
            F=Y[T]; X=(a,b,r); y=lambda x:x%h in F; D={x for x in range(h) if y(x)!=y(x+1)}
            for x in K:
                p,m=(x+a,x) if y(x+r) else (x,x+a)   # sign +: the right end is crossed; sign -: the left end
                rec('(1) edges that cross a contour join different values',y(p)==y(p+r),X); rec('control: so do the other edges beside the same kinks',y(m)==y(m+r),X)
            cs=cycles(F,a,r,h); l,s=len(cs[0][1]),sum(cs[0][1]); rec('all cycles have the same slope',all(sum(w)*l==s*len(w) for _,w in cs),X)
            pos={}; ok=zero=True
            for z in D:
                if z in pos: continue
                pos[z]=(0,0); st=[z]
                while st:
                    x=st.pop(); n,j=pos[x]
                    for u,dn,dj in ((x+a,0,1),(x-a,0,-1),(x+r,1,0),(x-r,-1,0)):
                        u%=h
                        if u in D and y(u)!=y(x):
                            q=(n+dn,j+dj)
                            if u not in pos: pos[u]=q; st.append(u)
                            else:
                                e,f=q[0]-pos[u][0],q[1]-pos[u][1]
                                if (e,f)!=(0,0): zero=False
                                if e%l or f*l!=e*s: ok=False
            rec('(1),(2) displacements of closed walks are multiples of (ell,sigma)',ok,X); rec('control: all displacements are 0',zero,X)
            for x,w in cs:
                O=[x]
                for t in w[:-1]: O.append((O[-1]+r+t*a)%h)
                i=0
                while not any((o+i)%h in D or (o+i+a)%h in D for o in O) and i<=h: i+=1
                rec('(3) a translate of the contour by a multiple of rho_1 is a contour beside D(Y)',i<=h and all((o+u)%h in K for o in O for u in range(i+1)),X); rec('control: no translation is needed',i==0,X)
for k in sorted(C,key=str): print(*k,C[k])
print('first exceptions:',ex)
