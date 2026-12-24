"""Section 6: rows of type (H), read from the rule for wins and losses, all r with gcd(a,b,r)=1; p from the mex rule for c=60h+r.
usage: check_symmetry.py direct hmax"""
import sys,subprocess
from collections import Counter
from math import gcd
from check_steps import seq,rows,kinks
C=Counter(); ex={}; J=[]
def rec(k,ok,x):
    C[k,bool(ok)]+=1
    if not ok and not k.startswith('control'): ex.setdefault(k,[]).append(x)
def conditions(a,b,r,N,P,q):
    "conditions (a)-(e) of Lemma 6.4 for N kinks, P of them with the sign +, and a translation q | h"
    h=a+b; d=gcd(a,b); dl=abs(b%(2*a)-a); l=q*d//gcd(q,d)
    if not(1<=N<=dl and (dl-N)%2==0 and N%d==0 and (N*r+(2*P-N)*a)%h==0 and P%(h//q)==0 and (N-P)%(h//q)==0): return False
    return (N//d*l)%h==0 and N//d*l//h>=1 and (N//d*l//h-l//d)%2==0
def candidate(a,b,r,kind):
    h=a+b; dl=abs(b%(2*a)-a); top=h if kind=='mixed' else gcd(h,r+a if kind=='+' else r-a)
    Q=[q for q in range(1,top) if top%q==0]
    return any(conditions(a,b,r,N,P,q) for N in range(1,dl+1) for P in ([N] if kind=='+' else [0] if kind=='-' else range(1,N)) for q in Q)
for h in range(3,int(sys.argv[2])+1):
    lam=next(p for p in range(2,h+1) if h%p==0)
    for a in range(1,(h+1)//2):
        b=h-a; dl=abs(b%(2*a)-a)
        for r in range(h):
            if gcd(gcd(a,b),r)!=1: continue
            T=min(h+8,40); c=(T+4)*h+r; Y=rows(seq(a,b,c,(T+1)*c),c,h,T); J.append((a,b,60*h+r,r,dl,lam,Y[0],Y[1],Y[T-1],Y[T]))
o=subprocess.run([sys.argv[1]],input='\n'.join('%d %d %d'%j[:3] for j in J),capture_output=True,text=True,check=True).stdout.splitlines(); assert len(o)==len(J)
for (a,b,c,r,dl,lam,Y0,Y1,Z,Y),l in zip(J,o):
    p=int(l.split()[4]); h=a+b; X=(a,b,c,p); G=0
    for s in (a+b,a+c,b+c):
        if s%p==0: G=gcd(G,s)
    if dl<lam: rec('Theorem C: delta < least prime factor of a+b, gcd statement',G==p,X)
    if Y1==Y0 and dl: rec('6.6 Y_1=Y_0: p=a+b',p==h,X)
    if r in (a,b) and dl: rec('6.6 r=a or r=b: Y_1=Y_0',Y1==Y0,X)
    if Z!=Y: continue
    K=kinks(Y,a,h)
    if not K: rec('6.3 no kinks: p=2, a,b,c odd',p==2 and a%2==b%2==c%2==1,X); continue
    q=min(k for k in range(1,h+1) if h%k==0 and all((y+k)%h in Y for y in Y)); P=sum(1 for x in K if (x+r)%h in Y); N=len(K)
    kind='+' if P==N else '-' if P==0 else 'mixed'; want=h if kind=='mixed' else gcd(h,r+a if kind=='+' else r-a)
    rec('rows of type (H) with kinks: q=p',q==p,X); rec('6.2 gcd statement holds exactly if q is the predicted number',(G==p)==(q==want),X)
    rec('6.4 (a)-(e) for the true N, N+, q',conditions(a,b,r,N,P,q),X)
    rec('predicted q, '+('mixed' if kind=='mixed' else 'uniform'),q==want,X)
    if dl>=lam: rec('control: p=a+b if delta >= least prime factor',q==h,X)
    how='Theorem C' if dl<lam else 'Theorem 6.5' if not candidate(a,b,r,kind) else 'Proposition 6.6' if Y1==Y0 else 'left'
    if how=='Theorem C': assert not candidate(a,b,r,kind)
    C['proved by',how,kind if kind=='mixed' else 'uniform']+=1; C['proved by',how]+=1
for k in sorted(C,key=str): print(*k,C[k])
print('exceptions:',{k:(len(v),v[:4]) for k,v in ex.items()})
