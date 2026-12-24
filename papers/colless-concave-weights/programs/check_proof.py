#!/usr/bin/env python3
"""Exact checks for paper.md (rational numbers, standard library only).

  python3 check_proof.py N          Part 1: all 1<=b<=a<=N and 3<=m<=a+b.  Part 2: weights and examples.
  python3 check_proof.py N theta    control: 1/(j-1) is replaced by 1/(j-theta); it must fail for theta = 21/20

Part 1 checks Proposition 2 (f computed from GFB splits), the strictness conditions at m=n-1 and n=4, and the implemented
case formulas and bounds.  Part 2 checks the coefficients of Lemma 1 and Theorem E for pseudorandom weights with n<=40
(least cost and optimal root splits from a recursion over all splits), and the examples of Section 1.
Not checked: the breakpoint argument and every intermediate inequality."""
import sys
from fractions import Fraction as F
from collections import Counter
N=int(sys.argv[1]);cnt=Counter();ispow=lambda n:n&(n-1)==0
def gfb(n):
    p=2**(n.bit_length()-1);r=n-p
    if r==0:return (n//2,n//2)
    return (r,p) if 2*r>=p else (n-p//2,p//2)
T0=F(sys.argv[2]) if len(sys.argv)>2 else F(1)   # control: a value >1 must fail
INV=[None,None]+[1/(j-T0) for j in range(2,2*N+3)]
def ck(name,c,*info):
    cnt[name]+=1
    if not c:print('FAIL',name,info);sys.exit(1)
for m in range(3,2*N+1):
    v=lambda j:INV[max(m,j)]
    h=lambda a,b:abs(a-b)*v(a+b) if a!=b else F(0)
    f=[None,F(0),F(0)]
    for n in range(3,2*N+1):A,P=gfb(n);f.append(f[A]+f[P]+h(A,P))
    for a in range(1,N+1):
        for b in range(1,a+1):
            n=a+b
            if n<3 or m>n:continue
            G=f[a]+f[b]+h(a,b)-f[n];rep=set(gfb(n))=={a,b}
            ck('Prop2 F>=0',G>=0 and (not rep or G==0),m,a,b)
            if not rep and ((n>=5 and m==n-1) or n==4):ck('Prop2 strict',G>0,m,a,b)
            if ispow(a):
                D=a//2
                if D>b:
                    e=h(a,b)-h(D,b)-b*v(n);ck('S',e==(D-b)*(2*v(n)-v(D+b))>=0 and (m!=n-1 or e>0),m,a,b)
                continue
            A,P=gfb(a);T=n
            if b<P:
                E=h(A,P)+h(a,b)-h(A,b)-h(A+b,P)
                ck('X root',h(a,b)-h(A+b,P)==min(2*(P-b),2*A)*v(T),m,a,b)
                if A>P and b==1:
                    if m>=a:ck('X(iii) b=1,m>=a',E>0,m,a)
                    ck('G1/b=1',G>0,m,a)
                    if m<=a+1:
                        p=a.bit_length()-1;r=a-2**p;J=2**r.bit_length();s=f[r+1]-f[r]
                        ck('G1 chain',f[a+1]-f[a]<s+F(1,J)-F(1,2**p) and s<=1-F(1,r) and F(1,J)-F(1,2**p)<=F(1,r)-F(1,a) and h(a,1)==1-F(1,a),m,a)
                else:ck('X >0',E>0,m,a,b)
                if m==A+P:
                    be=F(b,T-1);q=E*(A+P-1)
                    if A>P:ck('X(iii) formula',q==(P-b)*(1-2*be),a,b)
                    elif b<A and P<=A+b:ck('X(ii)a',q==3*P-b-2*A-2*(P-b)*be>2*(P-A),a,b)
                    elif b<A:ck('X(ii)b',q==P+b-2*A*be>P,a,b)
                continue
            if ispow(b):
                if b==P and A>P:ck('L b=P',G==(A-P)*(v(A+P)+2*v(n))>0,m,a,b)
                continue
            B,Q=gfb(b)
            if P==Q:
                E=h(A,P)+h(B,P)+h(a,b)-h(A,B)-h(A+B,2*P);E2=abs(A-P)*v(A+P)+abs(B-P)*v(B+P)-(A-B)*v(A+B)+((A-B)-abs(A+B-2*P))*v(T)
                ck('C2 formula',E==E2,m,a,b)
                if B>P:ck('C2a',E>=2*(B-P)*(v(A+B)-v(T))>=0,m,a,b)
                elif A>P:
                    ck('C2b',E>0 or m<A+B and E>=0,m,a,b)
                    if m==A+B:ck('C2b mid',E==-F((A-P)*(P-B),(A+P-1)*(A+B-1))+F(2*min(P-B,A-P),T-1)>0,a,b)
                else:
                    ck('C2c',E>=0 and (m==T)<=(E==0),m,a,b)
                    if m==A+P:ck('C2c A+P',E==2*(P-A)*(v(A+P)-v(T))>0,a,b)
                    if m==B+P:ck('C2c B+P',E==(P-A)*(F(1,A+P-1)+F(1,B+P-1)-F(2,T-1))>0,a,b)
            elif P==2*Q and A<P:
                u=2*Q-A;y=B-Q;z=h(A,2*Q)+h(B,Q)+h(a,b)-h(A,B)
                if y<=u:
                    C=A+B-Q;E=z+h(C,Q)-h(C,2*Q)-h(C+2*Q,2*Q)
                    ck('C3 y<=u',E==u*v(4*Q-u)+y*v(2*Q+y)+min(2*y,2*Q-2*u)*v(3*Q+y-u)-(u-y)*v(4*Q+y-u)-2*y*v(T) and E>=y*(v(2*Q+y)-v(T))>=0,m,a,b)
                if y>=u:
                    C=A+B-2*Q;E=z+h(C,2*Q)-h(C,Q)-h(C+Q,4*Q)
                    ck('C3 y>=u',E==u*v(4*Q-u)+y*v(2*Q+y)+min(2*u,2*Q-2*y)*v(3*Q+y-u)-(y-u)*v(2*Q+y-u)-2*u*v(T)>=0 and (m<2*Q+y or E>=u*(v(4*Q-u)+v(2*Q+y)-2*v(T))),m,a,b)
            else:
                ck('C4 shape',P==2*Q and A>P and B>Q,a,b);r=a-4*Q;y=b-2*Q;z=2*Q+r+y
                if r<Q:
                    x=Q+r;E=h(x,Q)+h(B,Q)+h(A,2*Q)+h(a,b)-h(x,B)-h(x+B,4*Q)
                    ck('C4 r<Q',E==r*v(2*Q+r)+y*v(2*Q+y)+r*v(4*Q+r)-abs(r-y)*v(z)+2*r*v(T)>0,m,a,b)
                else:
                    E=h(r,2*Q)+h(A,2*Q)+h(a,b)-h(r,b)-h(r+b,4*Q);e=min(2*r,4*Q-2*y)
                    ck('C4 r>=Q',E==(2*Q-r)*v(2*Q+r)+r*v(4*Q+r)-(2*Q+y-r)*v(z)+e*v(T)>0 and e>=2*Q and 5*r>4*Q+r-1 and 4*y<z-1 and T-1<9*Q,m,a,b)
            ck('F>=E',G>=E,m,a,b)
print('Part 1: ALL OK',sum(cnt.values()));print(dict(cnt))

# Part 2 -------------------------------------------------------------------------------------------------------------
import random
def least(w,n):
    """least cost and set of optimal root splits for every number of leaves up to n; cost of the GFB tree"""
    M=[None,F(0),F(0)];R=[None,set(),{(1,1)}];G=[None,F(0),F(0)]
    for t in range(3,n+1):
        c={(t-b,b):M[t-b]+M[b]+(t-2*b)*w[t] for b in range(1,t//2+1)}
        M.append(min(c.values()));R.append({s for s in c if c[s]==M[t]})
        A,P=gfb(t);G.append(G[A]+G[P]+abs(A-P)*w[t])
    return M,R,G
rnd=random.Random(20261224);cnt=Counter()
for trial in range(400):
    n=rnd.randint(4,40);strict=trial%2==0
    lam={m:F(rnd.randint(1 if strict else 0,30),rnd.randint(1,30))*(1 if strict else rnd.randint(0,1)) for m in range(3,n+1)}
    w={j:sum(lam[m]/(max(m,j)-1) for m in lam) for j in range(3,n+1)};g={j:(j-1)*w[j] for j in w}
    ck('hypotheses',all(w[j]>=w[j+1] and g[j]<=g[j+1] for j in range(3,n)) and all(2*g[m]>=g[m-1]+g[m+1] for m in range(4,n)),trial)
    ck('Lemma 1',lam[3]==6*(w[3]-w[4]) and lam[n]==(n-1)*(g[n]-g[n-1]) and all(lam[m]==(m-1)*(2*g[m]-g[m-1]-g[m+1]) for m in range(4,n)),trial)
    M,R,G=least(w,n)
    for t in range(3,n+1):
        ck('Theorem E',M[t]==G[t],trial,t)
        if strict and t>=5:ck('Theorem E unique',R[t]=={tuple(sorted(gfb(t),reverse=True))},trial,t)
def example(name,w,n,split,cg,ct):
    M,R,G=least(w,n);a,b=split;g={j:(j-1)*w[j] for j in w}
    broken=[not all(w[j]>=w[j+1] for j in range(3,n)),not all(g[j]<=g[j+1] for j in range(3,n)),not all(2*g[m]>=g[m-1]+g[m+1] for m in range(4,n))]
    ck('example '+name,G[n]==cg and M[n]==ct==M[a]+M[b]+(a-b)*w[n]<cg and sum(broken)==1,G[n],M[n],broken)
    return broken.index(True)
b1=example('w',{j:F(j-2,j-1) for j in range(3,7)},6,(3,3),F(8,5),F(1))
b2=example('g',{3:F(1),4:F(2,3),5:F(1,4)},5,(4,1),F(5,4),F(3,4))
b3=example('concave',{j:max(F(1,j),F(1,6)) for j in range(3,14)},13,(7,6),F(31,30),F(1))
ck('each hypothesis broken once',[b1,b2,b3]==[0,1,2])
w={j:min(F(1,10),F(1,j)) for j in range(3,61)};M,R,G=least(w,60);ck('min(1/10,1/j), n<=60',M==G)
for x in range(-6,7):          # n=5: exact condition of Section 1
    for y in range(-6,7):
        for z in range(-6,7):
            M,R,G=least({3:F(x),4:F(y),5:F(z)},5)
            true=min(z+x,3*z,3*z+2*y+x)      # the three shapes with five leaves
            ck('n=5 recursion',M[5]==true and G[5]==z+x,x,y,z)
            ck('n=5',(z+x==true)==(x<=2*z and y+z>=0),x,y,z)
print('Part 2: ALL OK',sum(cnt.values()));print(dict(cnt))
