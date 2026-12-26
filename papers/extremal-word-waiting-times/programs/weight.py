# Independent check of the fixed-weight theorem. Written from the definition; no code of the Codex job is used.
# Words with r ones and N zeros, letters i.i.d., P(1)=p.  E T_w computed (i) by a first-step linear system on
# prefixes (failure states found by string comparison), (ii) by the border sum.
import itertools, sys
from fractions import Fraction as F
def E_sys(w,p):
    n=len(w); A=[[F(0)]*n+[F(1)] for _ in range(n)]
    for j in range(n):
        A[j][j]+=1
        for x,px in ((0,1-p),(1,p)):
            h=w[:j]+(x,)
            k=max(k for k in range(min(n,j+1)+1) if h[len(h)-k:]==w[:k])
            if k<n: A[j][k]-=px
    for c in range(n):
        s=next(i for i in range(c,n) if A[i][c]!=0); A[c],A[s]=A[s],A[c]
        v=1/A[c][c]; A[c]=[x*v for x in A[c]]
        for i in range(n):
            if i!=c and A[i][c]!=0:
                f=A[i][c]; A[i]=[x-f*y for x,y in zip(A[i],A[c])]
    return A[0][n]
def E_bor(w,p):
    n=len(w); t=F(0); m=F(1)
    for k in range(1,n+1):
        m/= p if w[k-1] else 1-p
        if w[:k]==w[n-k:]: t+=m
    return t
def words(r,N):
    n=r+N
    for c in itertools.combinations(range(n),r): yield tuple(int(i in c) for i in range(n))
def claim(r,N):   # None if the hypothesis N>=(r-1)b fails
    b=-(-N//(r+1)); v=N-(r-1)*b
    if v<0: return None
    mk=lambda a,c:(0,)*a+((1,)+(0,)*b)*(r-1)+(1,)+(0,)*c
    return b,v//2,{mk(v//2,v-v//2),mk(v-v//2,v//2)}
def value(r,N,p):
    b,m,_=claim(r,N); q=1-p
    return sum(1/(p**(r-i)*q**(N-i*b)) for i in range(r))+(1/q**m-1)/p
def codex(n,p):
    N=n-2; q=1-p; return 1/(p**2*q**N)+(1/q**(2*N//3)+1/q**(N//3)-1)/p
if __name__=="__main__":
    P=[F(1,100),F(1,5),F(1,3),F(1,2),F(2,3),F(4,5),F(99,100)]; bad=0
    c=0
    for r in range(1,5):
        for N in range(0,6):
            for w in words(r,N):
                for p in (F(1,3),F(1,2),F(4,5)): c+=1; bad+= E_sys(w,p)!=E_bor(w,p)
    print('system = border sum:',c,'bad',bad)
    ctl=0;done=0
    for n in range(2,41):
        for p in P:
            L=[(E_bor(w,p),w) for w in words(2,n-2)]; M=max(L)[0]; A={w for e,w in L if e==M}
            ok= M==codex(n,p)==value(2,n-2,p) and A==claim(2,n-2)[2]; bad+=not ok; done+=1
            if n>=4: ctl+= M!=codex(n,p)-1/p
    print('two ones, n<=40, 7 biases:',done,'cases, bad',bad,'; control (formula shifted) rejected',ctl,flush=True)
    un={}
    for r in range(3,8):
        top={3:26,4:18,5:15,6:12,7:9}[r]; good=0
        for N in range(0,top+1):
            W=list(words(r,N)); B=[]   # borders once, as (ones,zeros)
            for w in W:
                n=len(w); B.append([(sum(w[:k]),k-sum(w[:k])) for k in range(1,n) if w[:k]==w[n-k:]])
            args=[]
            for p in P:
                q=1-p; ip=[1/p**i for i in range(r+1)]; iq=[1/q**i for i in range(N+1)]
                X=[sum(ip[a]*iq[z] for a,z in bb) for bb in B]; M=max(X); args.append({w for w,x in zip(W,X) if x==M})
                if claim(r,N):
                    ok= M+ip[r]*iq[N]==value(r,N,p) and args[-1]==claim(r,N)[2]; bad+=not ok; good+=ok
            if not claim(r,N): un[r,N]=(all(a==args[0] for a in args),[''.join(map(str,sorted(a)[0]))+'x%d'%len(a) for a in args])
        print('r',r,'N<=',top,'theorem cases ok',good,'bad so far',bad,flush=True)
    for k,v in un.items(): print('outside hypothesis',k,'same maximisers for all 7 biases' if v[0] else 'DEPENDS ON BIAS',v[1] if not v[0] else v[1][0])
    print('TOTAL BAD',bad); sys.exit(bad>0 or ctl==0)
