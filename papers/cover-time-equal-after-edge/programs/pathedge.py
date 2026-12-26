# exact cover times of the path 0..N with one added edge {a,b}, by first-step analysis on the network
from fractions import Fraction as F
import sys
def two(a,L,r,num):   # tails a>=1, r>=1 ; arc a..b of length L>=2 ; returns list t[s], s=0..a+L+r
    A={};B={};X={};Y={}
    for ln in range(0,L):
        for fl,fr in ((1,1),(0,1),(1,0),(0,0)):
            for p in ([1] if ln==0 else range(1,L-ln+1)):
                q=p+ln-1; k=(p,q,fl,fr) if ln else (0,0,fl,fr)
                if ln==0 and fl and fr: A[k]=B[k]=num(0); continue
                if ln==1:
                    e=(0,0,fl,fr); X[k]=Y[k]=num(0) if fl and fr else ((L-p)*A[e]+p*B[e])/L+p*(L-p)
                elif ln>1:
                    n1=(p+1,q,fl,fr); X[k]=(A[n1]+p*X[n1])/(p+1)+p
                    m=L-q; n2=(p,q-1,fl,fr); Y[k]=(B[n2]+m*Y[n2])/(m+1)+m
                c1=num(0);d1=num(0);c2=num(0);d2=num(0)
                if ln:
                    c1+=num(1)/p; d1+=X[k]/p+p; m=L-q; c2+=num(1)/m; d2+=Y[k]/m+m; g=num(1); d1+=1; d2+=1
                else: g=num(1)+num(1)/L; d1+=1+L; d2+=1+L
                if fl: d1+=2*a
                else:
                    z=(k[0],k[1],1,fr); v=num(0) if (ln==0 and fr) else A[z]+a*a; c1+=num(1)/a; d1+=v/a+a
                if fr: d2+=2*r
                else:
                    z=(k[0],k[1],fl,1); v=num(0) if (ln==0 and fl) else B[z]+r*r; c2+=num(1)/r; d2+=v/r+r
                # (c1+g)A - gB = d1 ; (c2+g)B - gA = d2
                D=(c1+g)*(c2+g)-g*g; A[k]=(d1*(c2+g)+g*d2)/D; B[k]=(d2*(c1+g)+g*d1)/D
    N=a+L+r; t=[None]*(N+1); f=(1,L-1)
    T0=A[f+(1,0)]+a*a; TN=B[f+(0,1)]+r*r; A0=A[f+(0,0)]; B0=B[f+(0,0)]
    for s in range(a+1): t[s]=((a-s)*T0+s*A0)/a+s*(a-s)
    for s in range(r+1): t[N-s]=((r-s)*TN+s*B0)/r+s*(r-s)
    ea=lambda d:A[(d+1,L-1,0,0)] if d<L-1 else A[(0,0,0,0)]
    eb=lambda c:B[(1,c-1,0,0)] if c>1 else B[(0,0,0,0)]
    inner(t,a,L,ea,eb,num); return t
def inner(t,off,L,ea,eb,num):
    # start inside the arc; visited [c,d]; lo=value on arrival at c, hi=value on arrival at d
    lo={};hi={}
    for d in range(1,L): lo[(0,d)]=ea(d)
    for c in range(1,L): hi[(c,L)]=eb(c)
    for w in range(L-1,0,-1):
        for c in range(1,L-w+1):
            d=c+w-1
            if d>L-1: continue
            u=lo[(c-1,d)]; v=hi[(c,d+1)]; W=w+1
            lo[(c,d)]=((W-1)*u+v)/W+(W-1); hi[(c,d)]=((W-1)*v+u)/W+(W-1)
    for k in range(1,L): t[off+k]=lo[(k,k)]
def one(a,L,num):     # tail a>=1, cycle a..a+L closed by the edge {a,a+L}, cycle length C=L+1
    C=L+1; A={};X={};Y={}
    for ln in range(0,C):
        for fl in (1,0):
            for p in ([1] if ln==0 else range(1,C-ln+1)):
                q=p+ln-1; k=(p,q,fl) if ln else (0,0,fl)
                if ln==0 and fl: A[k]=num(0); continue
                c=num(0); d=num(0)
                if ln==1: X[k]=Y[k]=num(0) if fl else A[(0,0,fl)]+p*(C-p)
                elif ln>1:
                    n1=(p+1,q,fl); X[k]=(A[n1]+p*X[n1])/(p+1)+p; m=C-q; n2=(p,q-1,fl); Y[k]=(A[n2]+m*Y[n2])/(m+1)+m
                if ln: m=C-q; c+=num(1)/p+num(1)/m; d+=X[k]/p+p+Y[k]/m+m
                else: d+=2*C
                if fl: d+=2*a
                else: v=num(0) if ln==0 else A[(p,q,1)]+a*a; c+=num(1)/a; d+=v/a+a
                A[k]=d/c
    t=[None]*(a+L+1); T0=A[(1,C-1,1)]+a*a; A0=A[(1,C-1,0)]
    for s in range(a+1): t[s]=((a-s)*T0+s*A0)/a+s*(a-s)
    inner(t,a,C,lambda d:A[(d+1,C-1,0)] if d<C-1 else A[(0,0,0)],lambda c:A[(1,c-1,0)] if c>1 else A[(0,0,0)],num)
    return t
def cover(N,a,b,num=F):
    if a==0 and b==N: return [num(N*(N+1))/2]*(N+1)
    if a==0: return one(N-b,b,num)[::-1]
    if b==N: return one(a,b-a,num)
    return two(a,b-a,N-b,num)
def brute(n,E):       # independent: exact linear systems over (visited set, position)
    adj=[[] for _ in range(n)]
    for u,v in E: adj[u].append(v); adj[v].append(u)
    full=(1<<n)-1; val={}
    for S in sorted(range(1,full+1),key=lambda s:-bin(s).count('1')):
        vs=[v for v in range(n) if S>>v&1]
        if S==full:
            for v in vs: val[S,v]=F(0)
            continue
        ix={v:i for i,v in enumerate(vs)}; m=len(vs); M=[[F(0)]*(m+1) for _ in range(m)]
        ok=any(not S>>w&1 for v in vs for w in adj[v])
        comp={vs[0]};st=[vs[0]]
        while st:
            for w in adj[st.pop()]:
                if S>>w&1 and w not in comp: comp.add(w);st.append(w)
        if len(comp)<m: continue
        for v in vs:
            r=M[ix[v]]; r[ix[v]]+=len(adj[v]); r[m]+=len(adj[v])
            for w in adj[v]:
                if S>>w&1: r[ix[w]]-=1
                else: r[m]+=val[S|1<<w,w]
        for c in range(m):
            p=next(i for i in range(c,m) if M[i][c]); M[c],M[p]=M[p],M[c]; iv=1/M[c][c]; M[c]=[x*iv for x in M[c]]
            for i in range(m):
                if i!=c and M[i][c]: f=M[i][c]; M[i]=[x-f*y for x,y in zip(M[i],M[c])]
        for v in vs: val[S,v]=M[ix[v]][m]
    return [val[1<<s,s] for s in range(n)]
if __name__=='__main__':
    for N in range(2,8):
        P=[(i,i+1) for i in range(N)]
        assert brute(N+1,P)==[N*N+s*(N-s) for s in range(N+1)]
        for a in range(N+1):
            for b in range(a+2,N+1): assert cover(N,a,b)==brute(N+1,P+[(a,b)]),(N,a,b)
    print('formula = brute force for all path+edge with N<=7')
