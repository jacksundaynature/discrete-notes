"""Exact lotteries (costs 0/1 only) for the lists of cover.cpp.  usage: lot5.py OUT n:r:k ..."""
import sys,subprocess,time
from fractions import Fraction as F
import numpy as np
from scipy.optimize import linprog
P=subprocess.Popen(['./enumerate'],stdin=subprocess.PIPE,stdout=subprocess.PIPE,text=True)
def get(n,ds,lim):
    P.stdin.write(f"{n} {len(ds)} {lim} {' '.join(map(str,ds))}\n");P.stdin.flush();k=int(P.stdout.readline())
    L=[P.stdout.readline().split() for _ in range(k)]
    return np.array([[ord(x)-48 for x in s] for s,_ in L],dtype=np.int64).reshape(-1,n,n),[a for _,a in L]
def verify(n,ds,L):
    """from the definitions, item by item; L = [(prob, holder string)]"""
    if sum(q for q,_ in L)!=1 or min(q for q,_ in L)<=0:return False
    E=[[F(0)]*n for _ in range(n)]
    for q,a in L:
        B=[[k for k in range(len(ds)) if int(a[k])==j] for j in range(n)];C=[[sum(ds[k]>>i&1 for k in B[j]) for j in range(n)] for i in range(n)]
        for i in range(n):
            for k in B[i]:
                v=C[i][i]-(ds[k]>>i&1)
                if any(v>C[i][j] or v>C[j][j] for j in range(n) if j!=i):return False
            for j in range(n):E[i][j]+=q*C[i][j]
    return all(E[i][i]==E[0][0]<=E[i][j] for i in range(n) for j in range(n))
def solve_exact(R,n):
    k=len(R)
    if not k:return None
    A=np.array([R[:,i,i]-R[:,i,j] for i in range(n) for j in range(n) if i!=j]);E=np.array([np.ones(k)]+[R[:,i,i]-R[:,0,0] for i in range(1,n)])
    s=linprog(np.zeros(k),A_ub=A,b_ub=np.zeros(len(A)),A_eq=E,b_eq=[1]+[0]*(n-1),method='highs-ds')
    if s.status!=0:return None
    for d in(60,720,5040,10**5,10**7):
        p=[(F(float(x)).limit_denominator(d),t) for t,x in enumerate(s.x) if x>1e-10]
        if sum(q for q,_ in p)==1:yield_=p;return yield_
    return None
def lottery(n,ds):
    for lim in(300,3000,40000,400000):
        R,al=get(n,ds,lim);p=solve_exact(R,n)
        if p:
            L=[(q,al[t]) for q,t in p]
            if verify(n,ds,L):return L
        if len(R)<lim:break
    return None
if __name__=='__main__':
    out=open(sys.argv[1],'w');t0=time.time()
    assert lottery(2,[3,2]) is None and not verify(2,[3,2],[(F(1),'01')])
    for a in sys.argv[2:]:
        n,r,k=map(int,a.split(':'));N=f=mx=0
        for l in subprocess.run(['./cover',str(n),str(r),'reg',str(k)],capture_output=True,text=True).stdout.split('\n'):
            if l[:1]!='X':continue
            ds=[(1<<n)-1]*r+[int(x) for x in l.split()[1:]]+[0];L=lottery(n,ds);N+=1
            if L is None:f+=1;print('NONE FOUND',n,r,k,ds,flush=True)
            else:mx=max(mx,len(L));out.write(f"{n} {r} {k} | {' '.join(map(str,ds))} | {' '.join(f'{q}:{x}' for q,x in L)}\n")
        print(a,'instances',N,'without lottery',f,'largest support',mx,round(time.time()-t0),flush=True)
