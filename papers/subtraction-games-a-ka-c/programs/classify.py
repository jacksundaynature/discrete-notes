"""Compares the table of Theorem 1 of the paper (which case holds for which residue) with the computation.
 (1) state machine and table  (2) least period p by direct computation and table  (3) control: equality at a boundary counted to the other case"""
import sys
from math import gcd
from winner import run
from verify import direct
def F(k,a,j,s,strict=True):
    m=k//2; lt=(lambda x,y:x<y) if strict else (lambda x,y:x<=y)
    if j==k: return 'S' if s>0 else '0'
    if j%2==0:
        i=j//2; return 'S' if lt((m+1)*s,(m-i)*a) else 'O' if lt((m+1-i)*a,(m+1)*s) else '0'
    i=(j-1)//2; return 'O' if lt(m*s,i*a) else 'S' if lt((i+1)*a,m*s) else '0'
def minperiod(g,n0,cands):
    """least period on [n0, len), searched among the divisors of the candidates cands"""
    tail=bytes(g[n0:]); 
    for P in cands:
        if tail[P:]==tail[:len(tail)-P]:
            for d in range(1,P+1):
                if P%d==0 and tail[d:]==tail[:len(tail)-d]: return P,d
    return None
if __name__=='__main__':
    n=b=0
    for k in range(4,21,2):
        for a in range(1,31 if k<=12 else 16):
            for j in range(k+1):
                for s in range(a): n+=1; b+=run(k,a,j,s)[0]!=F(k,a,j,s)
    print('(1) state machine and table',n,'differences',b,flush=True)
    n=b=c3=0; kinds={}
    for k,am in ((2,14),(4,11),(6,8),(8,6),(10,5),(12,4)):
        K=k+1
        for a in range(1,am+1):
            for j in range(k+1):
                for s in range(a):
                    last=run(k,a,j,s)[3]; q=last+k+8; c=K*a*q+j*a+s; n0=(last+3)*c; g=direct(a,k*a,c,n0+2*(c+k*a)+4*K*a)
                    r=minperiod(g,n0,(K*a,c+a,c+k*a)); f=F(k,a,j,s); n+=1
                    want={'S':c+a,'O':c+k*a}.get(f)
                    ok= r is not None and (r[1]==want if want else r[0]==K*a); b+=not ok
                    h=F(k,a,j,s,False)
                    if h!=f: c3+=1
                    if h!=f and r is not None and r[1]=={'S':c+a,'O':c+k*a}[h]: print('control passed',k,a,j,s)
                    kinds[f]=kinds.get(f,0)+1
        print('(2) k',k,'total',n,'differences',b,kinds,'residues on a boundary',c3,flush=True)
