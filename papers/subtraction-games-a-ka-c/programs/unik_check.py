"""Checks of Theorem 3 of the paper. (1) the words and (l,p) on a larger range (2) intermediate claims of the proof (3) controls"""
import random
from unik import parts,ok
from prover import exact
def rng(ms,as_,dq):
    for m in ms:
        for a in as_:
            for s in range(1,a):
                for q in range(max(1,m-1),max(1,m-1)+dq): yield m,a,s,q
n=bad=0
for m,a,s,q in list(rng(range(2,13),(2,3,4,5),3))+list(rng((2,3,5,7),(9,14),2)):
    k=2*m;c=(k+1)*a*q+k*a+s; L=c+6*a if m==2 else (m-1)*c+((m-1)*k-2)*a
    n+=1; bad+= ok(m,a,s,q) is not True or exact(a,k*a,c)!=(L,c+a)
print('(1) words, l, p: checks',n,'failures',bad)
cnt=dict(len=0,key=0,dist=0,shift=0); err=0
for m,a,s,q in rng(range(2,9),(2,3,5),2):
    k=2*m;b=k*a;h=(k+1)*a;c=h*q+b+s
    E='0'*a+'1'*a;T='2'*a;B=E*m+T;Y='0'*(a-s)+'3'*s+'1'*(a-s)+'2'*s;X='0'*(a-s)+'2'*s+'1'*(a-s)+'3'*s
    D=lambda i:E*(m-i)+'2'*s+E*i+'2'*(a-s); T1=lambda t:'2'*(a-s)+'3'*s if t==1 else T
    G0=B*(q+1)+'3'*s+X*(m-1)
    main=lambda t:E*t+T1(t)+B*(q+1-t)+''.join(D(i) for i in range(1,t))
    S=[G0]+[main(t)+D(t)+'2'*s+Y*(m-1-t) for t in range(1,m)]
    err+= len(G0)!=c+b-a or any(len(x)!=c+b for x in S[1:]); cnt['len']+=1
    # letter at n-c: S_t(u+a) for u < M (except T' for t=1), then 2^sY^{m-t} (3^sX^{m-1} for t=1)
    for t in range(1,m):
        prev=S[t-1]; M=len(main(t))-a; P=prev[len(prev)-c:]
        mt=main(t) if t>1 else E+T+main(1)[3*a:]
        err+= P!=mt[a:]+('2'*s+Y*(m-t) if t>1 else '3'*s+X*(m-1)); cnt['shift']+=1
    # no equal letters at distance b: B^2 D_1..D_m and the cyclic word C
    C=B*(q+2-m)+''.join(D(i) for i in range(1,m))+'2'*s
    for W in (B*2+''.join(D(i) for i in range(1,m+1)),C*2): err+= any(W[u]==W[u-b] for u in range(b,len(W))); cnt['dist']+=1
    err+= any(int(C[u])!=min(set(range(4))-{int(C[u-a]),int(C[u-b]),int(C[(u+a)%len(C)])}) for u in range(len(C))); cnt['key']+=1
print('(2) intermediate claims',cnt,'failures',err)
# (3) controls
random.seed(7); tot=rej=0
def rec(g,a,b,c,N):
    for n in range(N):
        o={g[n-d] for d in (a,b,c) if d<=n}
        if g[n]!=str(min(x for x in range(4) if str(x) not in o) if len(o)<4 else 4): return False
    return True
P=list(rng(range(2,9),(3,4,5),2))
for _ in range(400):
    m,a,s,q=random.choice(P); U,C=parts(m,a,s,q); i=random.randrange(len(U)+len(C)); w=U+C; ch=str((int(w[i])+random.randint(1,3))%4); w=w[:i]+ch+w[i+1:]
    U2,C2=w[:len(U)],w[len(U):]; g=U2+C2*2; tot+=1; rej+= not rec(g,a,2*m*a,(2*m+1)*a*q+2*m*a+s,len(g))
print('(3) one letter changed',tot,'rejected',rej)
tot=rej=0
for m,a,s,q in P:
    U,C=parts(m,a,s,q); g=U+C*2; tot+=1; rej+= not rec(g,a,2*m*a,(2*m+1)*a*q+2*m*a+s+1,len(g))
print('(3) c replaced by c+1',tot,'rejected',rej)
