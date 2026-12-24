"""The transformation of the garbage of one column. State = an input stream (left type with its 2 at 0, garbage, right type).
own is a pure type whose 2 is at eps=+1/-1 relative to the left type of the input. G(y)=mex{G(y-1),G(y-k),u(y)}.
The output, normalized by the left type of own, is the new state. First states: no input for y<0, then the start of a {1,k} column (2 at k); own has any of the k+1 phases.
Usage: closure.py k limit"""
import sys
from collections import deque
def pat(P,y,K): i=(y-P)%K; return 2 if i==0 else (i-1)%2
def drive(k,own,src,ystart,yend):
    """own(y): the letter of the column for y<ystart; src(y): the input letter or None"""
    G={y:own(y) for y in range(ystart-k-1,ystart)}
    for y in range(ystart,yend):
        o=(G[y-1],G[y-k],src(y)); v=0
        while v in o: v+=1
        G[y]=v
    return G
def normalize(k,G,P0,ystart,yend):
    """From the first place that differs from the left type P0 to the place where the right type begins: (start index, word, right type minus P0)"""
    K=k+1; R=[p for p in range(K) if all(G[y]==pat(p,y,K) for y in range(yend-K,yend))]
    if not R: return None
    R=R[0]; r=yend
    while r-1>=ystart and G[r-1]==pat(R,r-1,K): r-=1
    l=ystart
    while l<yend and G[l]==pat(P0,l,K): l+=1
    if l==yend: return ('pure',)
    r=max(r,l); return ((l-P0)%K,''.join(str(G[y]) for y in range(l,r)),(R-P0)%K)
def step(k,st,eps):
    K=k+1
    if st==('pure',): return st
    l,w,R=st; n=len(w)
    src=lambda y: pat(0,y,K) if y<l else (int(w[y-l]) if y<l+n else pat(R,y,K))
    own=lambda y: pat(eps,y,K)
    ye=l+n+14*K; G=drive(k,own,src,l,ye); return normalize(k,G,eps%K,l,ye)
if __name__=='__main__':
    k=int(sys.argv[1]); lim=int(sys.argv[2]); K=k+1; init=set()
    for P in range(K):                                     # phase P of own; the input is pat(k) from y>=0 on
        G=drive(k,lambda y:pat(P,y,K),lambda y:pat(k,y,K),0,14*K); s=normalize(k,G,P,0,14*K); init.add(s)
    seen={s:0 for s in init}; dq=deque(init); bad=0; mxw=0
    while dq and len(seen)<lim:
        s=dq.popleft()
        for e in (1,-1):
            t=step(k,s,e)
            if t is None: bad+=1; continue
            if t not in seen: seen[t]=seen[s]+1; dq.append(t); mxw=max(mxw,len(t[1]) if len(t)>1 else 0)
    print('k',k,'first',len(init),'states reached',len(seen),'closed' if not dq else 'stopped at the limit','greatest depth',max(seen.values()),'longest garbage',mxw,'not settled',bad)
