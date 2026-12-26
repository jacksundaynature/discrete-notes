# Checks every intermediate claim of the proof of Theorem 2, pair by pair (exact integers).
import sys, itertools
from collections import Counter
from check import words,cor,r
def per(w,p): return all(w[i]==w[i-p] for i in range(p,len(w)))
def run(q,k,shift=0):
    R,t,rho=r(q,k),q**(k-1),r(q,k-1); N=Counter(); bad=0
    for A,B in itertools.permutations(words(q,k),2):
        ov=lambda u,v:{m for m in range(1,k) if u[k-m:]==v[:m]}
        AB,BA=ov(A,B),ov(B,A); b,d=[sum(q**m for m in s) for s in (AB,BA)]
        a1=rho-sum(q**m for m in ov(A,A)); c1=rho-sum(q**m for m in ov(B,B))
        F_=R*(a1+c1-b-d)-2*a1*c1+2*b*d; ca,cb=len(set(A))==1,len(set(B))==1
        if ca and cb: N['const-const']+=1; ok=F_==0
        elif ca:
            i=next(x for x in range(k) if B[x]!=A[0]); j=next(x for x in range(k) if B[k-1-x]!=A[0])
            if max(i,j)==k-1: N['const,run k-1']+=1; ok=F_==0
            else: N['const,other']+=1; ok=c1>=t and b+d<=t+shift*t and F_>0
        elif cb: continue
        elif k-1 in AB and k-1 in BA: N['alternating']+=1; ok=F_==0 and per(A,2)
        elif k-1 not in AB and k-1 not in BA: N['b,d<t']+=1; ok=b<t and d<t and min(a1,c1)>=t and F_>0
        elif k-1 in BA: continue
        else:
            U=A[1:]; u=b-t; D=t-d
            if len(set(U))==1: N['U const']+=1; ok=a1==c1==b==rho and d<rho and F_==(rho-d)*(R-2*rho)>0
            else:
                ok=u<=r(q,k-3) and d<=r(q,k-2) and min(a1,c1)>=t and F_>=(R-2*t)*(D-u)-2*u*D
                if q>=3: N['U nonconst q>=3']+=1; ok&=(R-2*t)*(D-u)-2*u*D>0
                elif k>=6:
                    ok&=(t-1)*(D-u)>u*D
                    if per(U,2): N['U alternating']+=1; ok&=3*u<t and d<=6
                    else:
                        N['U period>=3']+=1; ok&=4*u<=t-8
                        ok&= (2*d<=t-4) if k-2 not in BA else (8*d<=5*t-16)
                else: N['q=2,k<=5 enumerated']+=1; ok&=F_>0
        bad+=not ok
    return bad,dict(N)
if __name__=="__main__":
    tot=0
    for q,ks in ((2,range(2,10)),(3,range(2,6)),(4,range(2,5))):
        for k in ks: b,n=run(q,k); tot+=b; print(q,k,'bad',b,n,flush=True)
    c=run(2,5,-1)[0]; print('control (bound b+d<=0 instead of t) bad =',c,'must be >0'); print('TOTAL BAD',tot); sys.exit(tot>0 or c==0)
