#!/usr/bin/env python3
"""Direct check of the recursion of Section 5 for small n. For a random tree L_n (split i of r with probability p_i, sizes ceil(in/r))
the moment E Q_X(L_n)^{lam_n}, lam_n=min(1,r/n), is computed exactly from all trees in the support, for many trees X with weighted leaves,
and compared with the bound k_n from the recursion of the proof,
 k_n = sup_x sum_i p_i 2 x^{lam a_i}(1-x)^{lam(n-a_i)} (K_{a_i} K_{n-a_i})^lam /(1-x^{lam n}-(1-x)^{lam n}),  K_n=k_n^{1/lam_n}.
control: without the factor 2 the bound must be exceeded by some X."""
import random, math
from math import comb
random.seed(3); r=4; N=16
b=lambda i:(i/r)**i*(1-i/r)**(r-i)
w=[comb(r,i)*b(i) for i in range(1,r)]; p=[x/sum(w) for x in w]
def splits(n):                                   # list of (probability, size of A)
    if n<=r: return [(.5,1),(.5,n-1)]            # caterpillar for n<=r
    a={}
    for i in range(1,r):
        s=math.ceil(i*n/r) if 2*i<r else n-math.ceil((r-i)*n/r) if 2*i>r else None
        if s is None:
            for t in (n//2,n-n//2): a[t]=a.get(t,0)+p[i-1]/2
        else: a[s]=a.get(s,0)+p[i-1]
    return [(q,s) for s,q in a.items()]
lam=lambda n:min(1.,r/n)
def bounds(c):
    K=[None,1.]; 
    for n in range(2,N+1):
        l=lam(n); best=0
        for j in range(1,4000):
            x=j/8000; num=sum(q*(x**(l*a)*(1-x)**(l*(n-a))+(x**(l*(n-a))*(1-x)**(l*a) if c==2 else 0))*(K[a]*K[n-a])**l for q,a in splits(n))
            best=max(best,num/(1-x**(l*n)-(1-x)**(l*n)))
        K.append(best**(1/l))
    return K
# support of L_n: tree -> probability (unordered)
sup=[None,{0:1.}]
for n in range(2,N+1):
    d={}
    for q,a in splits(n):
        for A,pa in sup[a].items():
            for B,pb in sup[n-a].items():
                t=(A,B) if repr(A)<=repr(B) else (B,A); d[t]=d.get(t,0)+q*pa*pb
    sup.append(d)
print('trees in the support',[len(d) for d in sup[1:]])
size=lambda t:1 if t==0 else size(t[0])+size(t[1])
def host(x0,depth,kind):
    if depth==0: return None
    if kind==0: x=random.random()
    elif kind==1: x=x0
    else: x=random.choice(x0)
    return (x,host(x0,depth-1,kind) if kind else (host(x0,depth-1,0) if random.random()<.9 else None),host(x0,depth-1,kind) if kind else (host(x0,depth-1,0) if random.random()<.9 else None))
def moments(X):
    memo={}
    def Q(v,t):
        if t==0: return 1.
        if v is None: return 0.
        k=(id(v),t)
        if k in memo: return memo[k]
        x,a,b_=v; A,B=t; i,j=size(A),size(B); n=i+j
        z=x**n*Q(a,t)+(1-x)**n*Q(b_,t)+x**i*(1-x)**j*Q(a,A)*Q(b_,B)+x**j*(1-x)**i*Q(a,B)*Q(b_,A)
        memo[k]=z; return z
    return [None,1.]+[sum(q*Q(X,t)**lam(n) for t,q in sup[n].items())**(1/lam(n)) for n in range(2,NN+1)]
K2=bounds(2);K1=bounds(1);NN=12
hosts=[host(None,7,0) for _ in range(60)]+[host(x/20,7,1) for x in range(2,11)]+[host([.25,.5],7,2) for _ in range(20)]+[host([.1,.3,.5],7,2) for _ in range(20)]
m2=[0]*(NN+1);m1=[0]*(NN+1)
for X in hosts:
    M=moments(X)
    for n in range(2,NN+1): m2[n]=max(m2[n],M[n]/K2[n]); m1[n]=max(m1[n],M[n]/K1[n])
print('largest (moment norm)/(bound), n=2..%d:'%NN,*('%.3f'%x for x in m2[2:]))
print('control without factor 2:              ',*('%.3f'%x for x in m1[2:]))
print('bound holds:',max(m2[2:])<=1+1e-9,' control exceeded:',max(m1[2:])>1)
