# Second check: paper.md formulas, evaluated straight from the text (independent of check_paper.py helpers).
from mpmath import mp,mpf,log,sqrt,diff
import random
mp.dps=40; random.seed(1)
def c(k):
    k=mpf(k);q=k-1;N=k*k-k+1;L=log(k*k/q);g=(N/q-L)/N**2
    return k,q,N,L,g,1/q+2*g*q,log(q)-1-g*q*q,(log(q)+L/N)/2
mx=0
for K in [8,9,12,20,45]:
    k,q,N,L,g,b,a,C=c(K); s=q*(g+1/(2*k*k)); w=lambda r: sqrt((k+1)/r) if r<K else k/r; tau=lambda r:r*w(r)**2
    h=lambda r:(-log(w(r))+a/2-C+s*k+g*tau(r)**2)/r
    G=lambda r,d:h(r)+h(d)+(b-2*g*(tau(r)+tau(d)))*w(r)*w(d)+g*(w(r)*w(d))**2-2*s
    assert 1/(2*q*N)<=g<1/(q*N)
    for r in range(1,4*K):
        z=w(r)**2; R=mpf(r)
        P=(R*z-k)/q-log(z)+g*(k+2*q*R*z-(2*R-1)*R*z*z)-2*s*(R-k); mx=max(mx,abs(P-R*G(r,r)))
        if r>K:
            v=k/R; psi=(k*k/R-k)/q+2*log(R/k)-q*(R-k)/k**2; J=k*(1-v)*(1+v-v*v-2*q*(1-v)*(1+v)/v)
            mx=max(mx,abs(psi+g*J-P)); assert psi<0 and J<0
        if r<K:
            I=-3*k-4+(k+1)**2/R+2*q*(k-R); mx=max(mx,abs(1/q-log((k+1)/R)+q*(k-R)/k**2+g*I-P))
        for d in range(r+1,4*K,3):
            D=w(r)-w(d); lhs=G(r,d)-(G(r,r)+G(d,d))/2
            rhs=-b/2*D**2+2*g*D*(r*w(r)**3-d*w(d)**3)-g/2*(w(r)**2-w(d)**2)**2
            mx=max(mx,abs(lhs-rhs)); assert r*w(r)**3-d*w(d)**3<=(2*k+1)*D+mpf(10)**-30
print("Section 4 identities, max error",mp.nstr(mx,3))
# inequality (1) with the Theorem 1 weights on random matrices; also final bounds
import numpy as np
bad=0;cnt=0;mn=9
for _ in range(3000):
    K=random.choice([8,9,10]);n=random.randint(6,30);p=random.uniform(.15,.6)
    A=(np.random.default_rng(random.randrange(10**9)).random((n,n))<p).astype(float)
    
    with np.errstate(all='ignore'): sg,ld=np.linalg.slogdet(A)
    if sg==0 or not np.isfinite(ld) or ld<-1: continue
    k,q,N,L,g,b,a,C=[float(t) for t in c(K)]; r=A.sum(1);d=A.sum(0)
    w=lambda x:np.where(x<K,np.sqrt((k+1)/x),k/x)
    Z=A*np.outer(w(r),w(d)); B=np.sqrt(w(r))[:,None]*A*np.sqrt(w(d))
    ev=np.linalg.svd(B,compute_uv=False)**2; assert ev.max()<=k*k+1e-8
    rhs=a*n-np.log(w(r)).sum()-np.log(w(d)).sum()+b*Z.sum()-g*((Z.sum(1)**2).sum()+(Z.sum(0)**2).sum()-(Z**2).sum())
    s=q*(g+1/(2*k*k)); f=n*C+s*(A.sum()-k*n); cnt+=1
    bad+= (2*ld>rhs+1e-7) or (ld>f+1e-7); mn=min(mn,(f-ld)/n)
print("random matrices",cnt,"violations",bad,"min (bound-log|det|)/n",round(mn,4))
# plane block: k=8, order 7 (difference set)
D=[0,1,3,13,32,36,43,52];assert len({(x-y)%57 for x in D for y in D if x!=y})==56
A=np.zeros((57,57))
for i in range(57):
    for x in D:A[i,(i+x)%57]=1
print("k=8 plane: log|det|-57C_8 =",np.linalg.slogdet(A)[1]-57*float(c(8)[7]))

# near-extremal tests: flip a few entries of plane blocks (k=8: difference set above, k=9: mod 73)
D9=[0,1,3,7,15,31,36,54,63];assert len({(x-y)%73 for x in D9 for y in D9 if x!=y})==72
def plane(D,v):
    M=np.zeros((v,v))
    for i in range(v):
        for x in D:M[i,(i+x)%v]=1
    return M
bad=ctl=cnt=0;mn=9
for K,D0,v in [(8,D,57),(9,D9,73)]:
    q,g,C=[float(c(K)[i]) for i in (1,4,7)];s=q*(g+1/(2*K*K));A0=plane(D0,v)
    assert abs(np.linalg.slogdet(A0)[1]-v*C)<1e-8
    for T in range(3000):
        A=A0.copy()
        for _ in range(random.randint(1,6)):
            i,j=random.randrange(v),random.randrange(v);A[i,j]=1-A[i,j]
        with np.errstate(all='ignore'): sg,ld=np.linalg.slogdet(A)
        if sg==0 or not np.isfinite(ld): continue
        m=v*C+s*(A.sum()-K*v)-ld;cnt+=1;mn=min(mn,m);bad+=m<-1e-7;ctl+=m-0.002*v<0
print("near-plane matrices",cnt,"violations",bad,"min margin",round(mn,6),"| control (C lowered by 0.002) violations",ctl)
