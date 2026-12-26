"""Verification of the certificates from the definitions, and comparison of the lists with flat.py (other enumeration, other search)."""
import sys,random
from fractions import Fraction as F
from flat import flat,z,reg,key
cert={};N=0
def check(n,ds,L):
    K={sum(d>>i&1 for d in ds) for i in range(n)}
    if len(K)!=1 or sum(q for q,_ in L)!=1 or min(q for q,_ in L)<=0:return False
    E=[[F(0)]*n for _ in range(n)]
    for q,a in L:
        if len(a)!=len(ds):return False
        B=[[ds[k] for k in range(len(ds)) if int(a[k])==j] for j in range(n)]
        if sum(map(len,B))!=len(ds):return False
        c=[[sum(d>>i&1 for d in B[j]) for j in range(n)] for i in range(n)]
        for i in range(n):
            for d in B[i]:
                v=c[i][i]-(d>>i&1)
                if any(j!=i and (v>c[i][j] or v>c[j][j]) for j in range(n)):return False   # EFX, EQX
            for j in range(n):E[i][j]+=q*c[i][j]
    return all(E[i][i]==E[0][0] and E[i][i]<=E[i][j] for i in range(n) for j in range(n))
ctl=0
for f in sys.argv[1:]:
    for l in open(f):
        h,ds,L=l.split('|');n,r,k=map(int,h.split());ds=list(map(int,ds.split()));L=[(F(x.split(':')[0]),x.split(':')[1]) for x in L.split()]
        assert ds[:r]==[(1<<n)-1]*r and ds[-1]==0 and 0 not in ds[r:-1] and (1<<n)-1 not in ds[r:]
        assert check(n,ds,L);N+=1;cert.setdefault((n,r,k),set()).add(key(n,ds[r:-1]))
        if len(L)>1:ctl+=not check(n,ds,[(F(1),L[0][1])])   # control: one outcome alone
print('certificates verified',N,{k:len(v) for k,v in sorted(cert.items())});print('control: first outcome alone fails in',ctl)
for n,r,ks in((3,1,(1,2)),(4,1,(1,2,3)),(4,2,(1,2)),(5,1,(1,2,3)),(5,2,(1,2,3)),(5,3,(1,2)),(3,2,(1,)),(4,3,(1,)),(5,4,(1,))):
    for k in ks:
        S={key(n,l) for l in reg(n,k)};X={l for l in S if not flat(z(n,l),r,n)};assert X==cert.get((n,r,k),set()),(n,r,k)
        print('list',n,r,k,'classes',len(S),'without flat allocation',len(X),'= certificates',flush=True)
random.seed(1)
def rand(n,k):
    while True:
        d=[k]*n;l=[]
        while any(d):
            t=[x for x in range(1,(1<<n)-1) if all(d[i] or not x>>i&1 for i in range(n))]
            if not t:break
            t=random.choice(t);l.append(t);d=[d[i]-(t>>i&1) for i in range(n)]
        if not any(d):return l
C=[0,0]
for r,k,T in((1,4,1500),(1,5,1500),(2,4,1500)):
    for _ in range(T):
        l=rand(5,k);a=flat(z(5,l),r,5);assert a==(key(5,l) not in cert[5,r,k]);C[a]+=1
print('n=5, random instances with r,k = 1,4 / 1,5 / 2,4: list right; without/with flat allocation',C)
c=0
for n,r,ks in((3,1,(3,4,5,6)),(3,2,(2,3,4)),(4,1,(4,5,6,7)),(4,2,(3,4,5)),(4,3,(2,3)),(5,1,(6,7,8,9)),(5,2,(5,6,7)),(5,3,(3,4,5)),(5,4,(2,3))):
    for k in ks:
        for _ in range(300):assert flat(z(n,rand(n,k)),r,n);c+=1
print('random instances beyond the lists, all with a flat allocation:',c)
