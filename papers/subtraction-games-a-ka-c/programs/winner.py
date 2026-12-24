"""Which class survives: runs the state machine (without anchors) for k, a, j, s, and gives the sums of the lives.
Life: O_i -> i, S(i,.) -> m+1-i (number of decreases until death)"""
import sys
from math import gcd
from rowcheck import init_state,nxt
def run(k,a,j,s):
    m=k//2;K=k+1; d0=[(j+(x<s))%K for x in range(a)]
    cur=[init_state((k-d)%K,m) for d in d0]; sg=[1 if (k-d)%2==0 else -1 for d in d0]
    LO=sum(X[1] for X in cur if X[0]=='O'); LS=sum(m+1-X[1] for X in cur if X[0]=='S'); t=0; last=0
    N=a//gcd(a,s) if s else 1; q=0
    while q<N+m+1:
        new=[None]*a; ns=list(sg)
        for x in range(a):
            X=cur[(x-s)%a]; new[x]=nxt(X,sg[x],m)
            if X[0]!='0': ns[x]=1 if X[0]=='S' else -1
        t+=1
        if any(new[x]!=cur[(x-s)%a] for x in range(a)): last=t; q=0
        else: q+=1
        cur,sg=new,ns
    cl=''.join(sorted({X[0] for X in cur}-{'0'})) or '0'
    return cl,LO,LS,last,cur,sg
if __name__=='__main__':
    n=0; tab={}; ex={}
    for k in range(4,21,2):
        for a in range(1,25 if k<=12 else 14):
            for j in range(k+1):
                for s in range(a):
                    cl,LO,LS,last,_,_=run(k,a,j,s); n+=1; g=(LO>LS)-(LO<LS); key=(g,cl); tab[key]=tab.get(key,0)+1
                    ex.setdefault(key,[]).append((k,a,j,s,LO,LS,last))
    print(n,tab)
    for key in ex: print(key,ex[key][:6])
