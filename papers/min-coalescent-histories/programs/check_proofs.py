"""Finite checks of the inequalities in the proofs of Theorems 1 and 2 (not part of the proofs). Each check has a control that must fail."""
from fractions import Fraction as F
from math import comb,isqrt,lgamma,log,exp,pi,sqrt
import os,random,sys
sys.setrecursionlimit(10000)
def C(n,k): return (1 if n==0 else 0 if k<=0 else k*comb(2*n+k,n)//(2*n+k))
def out(name,ok,control): print("%-62s %s   control fails: %s"%(name,ok,not control))
# ---------- Theorem 1
def seq(lam):
    x=[F(0),F(1)]
    while True:
        y=lam*(x[-1]-x[-2])
        if y<=x[-1]: return x,y
        x.append(y)
for lam in (F(3),F(7,2),F(19,5),F(39,10)):
    x,y=seq(lam);H=len(x)-1;z=x+[y];psi=lambda k:x[min(k,H)]
    t=lambda l:all(sum(psi(i) for i in range(1,k+2))>=l*psi(k) for k in range(1,H+20))
    assert all(sum(z[1:k+2])==1+lam*z[k] for k in range(H+1))
    out("Lemma 3, lambda=%s, H=%d, L=%d"%(lam,H,-(-lam*x[H]//1)),t(lam),t(lam+F(3,10)))
S={0:[None]}
for n in range(1,12): S[n]=[(a,b) for p in range((n-1)//2+1) for i,a in enumerate(S[p]) for j,b in enumerate(S[n-1-p]) if not(2*p==n-1 and j<i)]
memo={}
def B(t,a):
    if t is None: return 1
    k=(id(t),a)
    if k not in memo: memo[k]=sum(B(t[0],j+1)*B(t[1],j+1) for j in range(1,a+1))
    return memo[k]
x,_=seq(F(3));H=len(x)-1;psi=lambda k:int(x[min(k,H)])
P=lambda L:all(B(t,a)>=3**n*psi(a-L) for n in range(1,12) for t in S[n] for a in range(L+1,L+H+4))
out("Proposition 4, lambda=3, L=27, all shapes with <=12 leaves",P(27),P(3))
def cut(t,d): return [] if t is None else [t] if d==0 else cut(t[0],d-1)+cut(t[1],d-1)
def depth(sh):
    for n in range(1,12):
        for t in S[n]:
            for d in range(1,5):
                p=1
                for s in cut(t,d): p*=B(s,d+1+sh)
                if B(t,1)<p: return False
    return True
out("cut at depth 1..4, all shapes with <=12 leaves",depth(0),depth(1))
# ---------- Theorem 2, Section 3
def f4(c): return all((4**e)**2*c*c*(e+1)**3>=((2*e+1)**2*comb(2*e,e))**2 for e in range(1,301))
out("(4), at k=1, e<=300 (constant 1/4)",f4(4),f4(2))
def W(r,k):                                # sequences of (6)
    v={k:1}
    for _ in range(r):
        w={}
        for x,c in v.items():
            for i in range(2,x+2): w[i]=w.get(i,0)+c
        v=w
    return v
def free(r,n,k):                           # P(J>=r) for the unconstrained word
    M=2*n+k-1;return F(sum(comb(n,j)*comb(n+k-1,2*r-j) for j in range(r,min(n,2*r)+1)),comb(M,2*r))
dec=dec0=mono=mono0=fkg=fkg0=True
for m in range(1,9):
    for r in range(1,7):
        P={}
        for k in range(1,9):
            w=W(r,k);tot=sum(c*C(m,i) for i,c in w.items());dec&=tot==C(m+r,k);dec0&=tot==C(m+r,k+1)
            P[k]=[F(sum(c*C(m,i) for i,c in w.items() if i>=t),tot) for t in range(1,10)]
            fkg&=P[k][k-1]>=free(r,m+r,k);fkg0&=P[k][k-1]>=free(r,m+r,k)+F(1,5)
        mono&=all(x<=y for k in range(1,8) for x,y in zip(P[k],P[k+1]));mono0&=all(x>=y for k in range(1,8) for x,y in zip(P[k],P[k+1]))
out("(6), m<=8, r<=6, k<=8",dec,dec0)
out("Lemma 5, monotone in k, same range",mono,mono0)
out("Lemma 5, comparison with the free word, same range",fkg,fkg0)
out("Lemma 5, free word >=2/5, m=10000 and 40000, k<=sqrt(m)/100",all(free(r,m+r,k)>=F(2,5) for m in (10000,40000) for k in range(1,isqrt(m)//100+1) for r in (1,2,5,30,200,1000)),free(400,800,100)>=F(2,5))
def l10(c): return all(F(c*C(p-1,k),4**(p-1))**2*p**3>=(k*2**k)**2 for p in range(100,500,7) for k in range(1,isqrt(p)+1))
out("(10), 100<=p<500, k<=sqrt(p) (constant 1/12)",l10(12),l10(3))
lb=lambda n,k:log(k)-log(2*n+k)+lgamma(2*n+k+1)-lgamma(n+1)-lgamma(n+k+1)-n*log(4)
def t(n):
    k=1
    while k*2**k<n**1.5: k+=1
    return k
def c34(p,Q,sh):                           # Q b(p-1,k) >= (5/2) R'^p for t(p)-sh <= k <= 6p
    a=max(1,t(p)-sh);ks={a+i for i in range(300)}|{int(a*1.05**i) for i in range(500) if a*1.05**i<=6*p}
    return all(log(Q)+lb(p-1,k)>=log(2.5)+p*log(1+k*k/(4*p*(p+k))) for k in ks if k<=6*p)
ps=[10**i for i in range(2,11)]
out("Cases 3 and 4, p=10^2,...,10^10, Q=40 (floating point)",all(c34(p,40,0) for p in ps),all(c34(p,40,6) for p in ps))
rnd=random.Random(5)
def tree(n):
    if n==0: return None
    p=rnd.randint(0,n-1);return (tree(p),tree(n-1-p))
def ev(t,a,mm):
    if t is None: return 1
    k=(id(t),a)
    if k not in mm: mm[k]=sum(ev(t[0],j+1,mm)*ev(t[1],j+1,mm) for j in range(1,a+1))
    return mm[k]
def rcut(t,d):
    if t is None: return []
    if rnd.random()<.3: return [(t,d)]
    return rcut(t[0],d+1)+rcut(t[1],d+1)
cu=cu0=True
for _ in range(3000):
    T=tree(rnd.randint(2,30));mm={};x=y=1
    for s,d in rcut(T,0): x*=ev(s,d+1,mm);y*=ev(s,d+2,mm)
    h=ev(T,1,mm);cu&=h>=x;cu0&=h>=y
out("Section 3.4, cut at different depths, 3000 random trees",cu,cu0)
def cnt(q): return max(sum(min(2.0**d,N*(d**q*2.0**d)**(-2/3)) for d in range(1,400))/(N**.6*log(N)**-.4) for N in (10.0**i for i in range(3,61,3)))<4
out("Section 3.4, sum over d, N<=10^60 (floating point)",cnt(1),cnt(0))
G=[1]+[int(l.split()[1]) for l in open(os.path.join(os.path.dirname(os.path.abspath(__file__)),"..","data","g_values.txt")) if l[0].isdigit()]
print("(N log 4 - log h^-)/(N^.6 (log N)^-.4) (floating point):",", ".join("N=%d: %.3f"%(N,(N*log(4)-log(min(G[p]*G[N-1-p] for p in range(N))))/N**.6*log(N)**.4) for N in (20,40,80,142)))
# ---------- Theorem 2, Section 4
def crown(d,l):
    v=[C(l,k) for k in range(1,d+3)]
    for _ in range(d):
        s=0;o=[]
        for j in range(1,len(v)): s+=v[j]**2;o.append(s)
        v=o
    return v[0]
rng=[(d,l) for d in range(1,8) for l in range(max(6,2*d+2),50,3)]
out("Section 4, Step 1",all(crown(d,l)*5**(2**d-1)<=9**(2**d-1)*C(l,d+1)**2**d for d,l in rng),all(crown(d,l)<=C(l,d+1)**2**d for d,l in rng))
bd=lambda l,k,c:log(C(l,k))<=log(k)+k*log(2)+l*log(4)-1.5*log(l)-log(c*sqrt(pi))+1e-9
out("Section 4, bound for C(l,k), l,k<=60 (floating point)",all(bd(l,k,2) for l in range(1,61) for k in range(1,61)),all(bd(l,k,3) for l in range(1,61) for k in range(1,61)))
