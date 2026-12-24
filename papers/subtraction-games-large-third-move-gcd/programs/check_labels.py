"""Section 6: inner residues, gcd(a,b,r)=1, delta>=1; rows by the local rule (tested against the game in check_plane.py). Labels 0..N-1 are the kinks of K_0 in the order of residues.
usage: check_labels.py hmin hmax"""
import sys
from collections import Counter
from math import gcd
from rowlib import *
C=Counter(); ex={}
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok: ex.setdefault(k,x)
for h in range(int(sys.argv[1]),int(sys.argv[2])+1):
    for a in range(1,(h+1)//2):
        b=h-a; N=delta(a,b); g=gcd(a,b)
        if not N: continue
        for r in range(N,h-N+1):
            if gcd(g,r)>1: continue
            Y=frozenset(x for x in range(b) if x%(2*a)<a); pos=sorted(kinks(Y,a,h)); assert len(pos)==N and pos[-1]-pos[0]==N-1; hist=[]; end='open'
            for t in range(3*h):
                S=set(pos); lab={x:i for i,x in enumerate(pos)}; s=[1 if (x+r)%h in Y else -1 for x in pos]
                if any((x+a)%h in S for x in pos): end='some kinks vanish'; break
                tau=[]; D=[]; sg=[]; gap=[]
                for i,x in enumerate(pos):
                    v=(x+r)%h; j=0
                    while v not in S: v=(v+s[i]*a)%h; j+=1
                    tau.append(lab[v]); D.append(s[i]*j); v=(x+a)%h; j=1
                    while v not in S: v=(v+a)%h; j+=1
                    sg.append(lab[v]); gap.append(j)
                hist.append((pos,tau,D,sg,gap)); Z=step(Y,a,r,h)
                if Z==Y: end='(H)'; break
                if len(set(s))==1: end='all kinks move in one direction'; break
                pos=[(x+r+s[i]*a)%h for i,x in enumerate(pos)]; Y=Z
            C['end:',end]+=1; assert end!='open'
            if end!='(H)': continue
            X=(a,b,r); m0=hist[0][1][0]; n=hist[0][3][0]; m=gcd(N,m0)
            rec('6.1 sigma(i)=i+n',all(H[3]==[(i+n)%N for i in range(N)] for H in hist),X); rec('6.2 tau(i)=i+m0 in all laps',all(H[1]==[(i+m0)%N for i in range(N)] for H in hist),X)
            rec('6 (3)',all(H[2][H[3][i]]-H[2][i]==H[4][H[1][i]]-H[4][i] for H in hist for i in range(N)),X)
            rec('6.3 distances of neighbours',all(hist[0][2][i+1]==hist[0][2][i] for i in range(N-1) if hist[0][1][i]!=N-1),X)
            rec('6.4 blocks',all((H[0][i+1]-H[0][i])%h==1 and H[2][i]==H[2][i+1] for H in hist for i in range(N-1) if (i+1)%m),X)
            rec('control: all neighbours stay together',all((H[0][i+1]-H[0][i])%h==1 for H in hist for i in range(N-1)),X)
            q=least(Y,h)
            if len(set(s))==1: rec('1.2 uniform: q=gcd(h,r+sa)',q==gcd(h,r+s[0]*a),X); rec('control: uniform and q=h',q==h,X)
            else: rec('1.3 mixed: q=h',q==h,X)
for k in sorted(C,key=str): print(*k,C[k])
print('first exceptions:'); [print(' ',k,ex[k]) for k in sorted(ex)]
