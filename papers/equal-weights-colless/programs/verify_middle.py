#!/usr/bin/env python3
"""Checks for Section 8 of the paper (1 < theta < 2), with rational numbers.

  python3 verify_middle.py N M         the saved output is for N = 200, M = 400

For seven values of theta: the recursion over all root splits for 3 <= n <= M (values and sets of optimal
root splits, compared with Theorem D), and the final comparison margins of the implemented cases for
1 <= b <= a <= N (not every intermediate estimate of the proof).  The line after the seven values gives,
for the last theta, the number of points and the smallest margin of each case.  Then two controls,
theta = 9/10 and theta = 21/10, which must fail."""
import sys
from collections import defaultdict
from fractions import Fraction as F
lg=lambda n:n.bit_length()-1
ispow=lambda n:n&(n-1)==0
def rep(n):
    k=lg(n);r=n-2**k
    if r==1:return 'U',1,2**k
    return ('H',r,2**k) if 2*r>=2**k else ('L',n-2**(k-1),2**(k-1))
def run(t,N,M):
    h=lambda a,b:F(0) if a==b else F(abs(a-b))/(a+b-t)
    f=[None,F(0)]
    for n in range(2,2*N+4):
        if ispow(n):f.append(F(0))
        else:
            _,A,P=rep(n);f.append(f[A]+h(A,P))
    # recursion with all splits
    m=[None,F(0),F(0)];badn=[]
    for n in range(3,M+1):
        v=[m[n-b]+m[b]+h(n-b,b) for b in range(1,n//2+1)];lo=min(v);m.append(lo)
        S={b for b in range(1,n//2+1) if v[b-1]==lo}
        w={n//2} if ispow(n) else {min(rep(n)[1:])}
        if S!=w or lo!=f[n]:badn.append(n)
    R=defaultdict(lambda:[0,None,[]])
    def rec(c,v,p):
        r=R[c];r[0]+=1
        r[1]=v if r[1] is None else min(r[1],v)
        if v<=0:r[2].append(p)
    for a in range(3,N+1):
        if ispow(a):
            for b in range(2,a):
                if 2*b<a: rec('S,b>=2',h(a,b)-(f[a+b]-f[b]),(a,b))
            continue
        T,A,P=rep(a);p=2**lg(a);r=a-p
        rec("G'",h(p,1)-F(2)/(a+p+1-t)-f[a+1]+f[a],(a,1))
        rec('b=1',f[a]+h(a,1)-f[a+1],(a,1))
        if T=='U':
            rec('U b=P',f[a]+h(a,P)-f[2*P+1],(a,P)); rec('UU',2*f[a]-f[2*a],(a,a))
        if T=='L':
            rec("G2'",f[a]+h(a,2)-f[a+2],(a,2))
            rec('C6',h(A,P)+h(1,P)+h(a,P+1)-h(A,1)-h(A+1,2*P),(a,P+1))
        for b in range(2,a+1):
            if b<P:
                if T=='L' and b==2:continue
                rec('X '+T,h(A,P)+h(a,b)-h(A,b)-h(A+b,P),(a,b));continue
            if ispow(b):
                if T=='L' and b==P: rec('L b=P',h(A,P)+h(a,P)-h(A,2*P),(a,b))
                continue
            S,B,Q=rep(b)
            if 'U' in (T,S):
                rec('direct F>0 with U',f[a]+f[b]+h(a,b)-f[a+b],(a,b));continue
            if P==Q:rec('C2',h(A,P)+h(B,P)+h(a,b)-h(A,B)-h(A+B,2*P),(a,b))
            elif T=='H':
                z=h(A,2*Q)+h(B,Q)+h(a,b)-h(A,B)
                if A+B<=3*Q:C=A+B-Q;rec('C3',z+h(C,Q)-h(C,2*Q)-h(C+2*Q,2*Q),(a,b))
                if A+B>=3*Q:C=A+B-2*Q;rec('C3',z+h(C,2*Q)-h(C,Q)-h(C+Q,4*Q),(a,b))
            else:
                q=a-4*Q
                if q>=Q:rec('C4',h(q,2*Q)+h(A,2*Q)+h(a,b)-h(q,b)-h(q+b,4*Q),(a,b))
                else:x=Q+q;rec('C4',h(x,Q)+h(B,Q)+h(A,2*Q)+h(a,b)-h(x,B)-h(x+B,4*Q),(a,b))
    z={c:(R[c][0],R[c][2][:3]) for c in R if R[c][2]}
    print('theta',t,'recursion n<=%d mismatches:'%M,badn[:5],'| points',sum(r[0] for r in R.values()),'| <=0:',z)
    return R
N=int(sys.argv[1]);M=int(sys.argv[2])
for t in (F(1000001,1000000),F(101,100),F(5,4),F(3,2),F(7,4),F(199,100),F(1999999,1000000)):R=run(t,N,M)
print({c:(R[c][0],float(R[c][1])) for c in R})
print('controls:');run(F(9,10),40,40);run(F(21,10),40,40)
