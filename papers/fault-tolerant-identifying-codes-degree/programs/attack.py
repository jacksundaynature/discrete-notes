"""random attack on the lower bounds: exact optimum (HiGHS) on random graphs of maximum degree D (regular and not regular), n small; and the facts of the proofs on random minimal codes"""
import random,sys,itertools,numpy as np
from math import ceil
from fractions import Fraction as F
from scipy.optimize import milp,LinearConstraint,Bounds
from scipy.sparse import lil_matrix
B={'RED':lambda D:F(4,2*D+1),'DET':lambda D:F(18,6*D+7),'ERR':lambda D:F(15,5*D+3)}
def ok(A,S,k):
    n=len(A);N=[(A[v]|{v})&S for v in range(n)];lo=3 if k=='ERR' else 2
    if min(map(len,N))<lo:return False
    for u,v in itertools.combinations(range(n),2):
        a,b=len(N[u]-N[v]),len(N[v]-N[u])
        if (k=='DET' and max(a,b)<2) or (k=='RED' and a+b<2) or (k=='ERR' and a+b<3):return False
    return True
def rnd(n,D,reg,rng):
    while 1:
        A=[set() for _ in range(n)]
        if reg:
            p=[v for v in range(n) for _ in range(D)];rng.shuffle(p);good=True
            for a,b in zip(p[::2],p[1::2]):
                if a==b or b in A[a]:
                    # switch repair by random restart limited
                    good=False;break
                A[a].add(b);A[b].add(a)
            if not good:continue
        else:
            for _ in range(12*n*D):
                a,b=rng.sample(range(n),2)
                if len(A[a])<D and len(A[b])<D and b not in A[a]:A[a].add(b);A[b].add(a)
        return A
def opt(A,k,tl=60):
    n=len(A);N=[A[v]|{v} for v in range(n)];R=[];lo=[];nv=n;low=3 if k=='ERR' else 2
    for v in range(n):R.append({w:1 for w in N[v]});lo.append(low)
    for u,v in itertools.combinations(range(n),2):
        if not N[u]&N[v]:continue
        if k=='DET':
            z=nv;nv+=1;r={w:1 for w in N[u]-N[v]};r[z]=-2;R.append(r);lo.append(0);r={w:1 for w in N[v]-N[u]};r[z]=2;R.append(r);lo.append(2)
        else:R.append({w:1 for w in N[u]^N[v]});lo.append(2 if k=='RED' else 3)
    M=lil_matrix((len(R),nv))
    for i,r in enumerate(R):
        for j,c in r.items():M[i,j]=c
    c=np.zeros(nv);c[:n]=1;z=milp(c,constraints=LinearConstraint(M.tocsr(),lo,np.inf),integrality=np.ones(nv),bounds=Bounds(0,1),options=dict(time_limit=tl))
    return {v for v in range(n) if z.x[v]>.5} if z.status==0 else None
def facts(A,S,k,D):
    n=len(A);s=len(S);x=[len((A[v]|{v})&S) for v in range(n)];h={v:len(A[v]&S) for v in S};f=[sum(x)<=(D+1)*s,s>=B[k](D)*n]
    if k=='DET':
        n2=[v for v in range(n) if x[v]==2];f+=[2*len(n2)<=s,all(max(x[u],x[v])>=4 for u in S for v in A[u]&S),3*sum(max(x[v]-3,0) for v in S)>=s]
    if k=='RED':f+=[2*sum(x[v]-2 for v in S)>=s]
    if k=='ERR':f+=[5*sum(x[v]-3 for v in S)>=2*s,all(max(x[u],x[v])>=4 for u in S for v in A[u]&S)]
    return all(f)
rng=random.Random(11);res={};bad=0;m=0
for t in range(int(sys.argv[1])):
    D=rng.choice((3,4,5));reg=rng.random()<.5;n=rng.randrange(8,19);n+=(n*D)%2 if reg else 0;A=rnd(n,D,reg and D<5,rng);D=max(map(len,A))
    for k in B:
        if not ok(A,set(range(n)),k):continue
        S=set(range(n));o=list(S);rng.shuffle(o)
        for v in o:
            if ok(A,S-{v},k):S.discard(v)
        m+=1;bad+=not facts(A,S,k,D);T=opt(A,k)
        if T is None:continue
        assert ok(A,T,k);bad+=not facts(A,T,k,D);r=res.setdefault((k,D),[0,9.]);r[0]+=1;r[1]=min(r[1],len(T)/n)
print('minimal codes',m,'violations',bad)
for (k,D),(c,q) in sorted(res.items()):print(k,'max degree',D,'optima',c,'least density %.4f'%q,'bound %.4f'%float(B[k](D)))
sys.exit(bad>0)
