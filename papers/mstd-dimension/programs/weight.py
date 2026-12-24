# Lemma W: MSTD, affine dim >=3, n=|A|  =>  sum_{r(s)>=6} w(r(s)) >= (2n^2-26n+108)/3,  w(r)=(r-2)(r-4)-3[r odd]
from collections import Counter
from math import ceil
w=lambda r:(r-2)*(r-4)-3*(r%2)
# term by term inequalities used
assert all(r*r<=6*r-8+3*(r%2) for r in range(1,6)) and all(r*r==6*r-8+3*(r%2)+w(r) for r in range(1,60))
assert all(d*d>=(2*k+1)*d-k*(k+1) for d in range(1,99) for k in range(9))
for n in range(8,60):
    N=n*(n-1)//2
    for S in range(1,n*(n+1)//2+1):
        up=6*n*n+3*n-8*S; l2=n*n+6+2*(5*(N-3)-6*((S-2)/2-3)); l3=n*n+6+2*(7*(N-3)-12*((S-2)/2-3))
        assert l2-up==2*S-8*n+24 and l3-up==2*n*n-10*n+60-4*S and 3*max(l2-up,l3-up)>=2*n*n-26*n+108
W=lambda n:(2*n*n-26*n+108)/3
for n in range(11,17): print(n,"weight>=",round(W(n),2),"centres r>=6 needed:",{p:ceil(ceil(W(n))/max(w(r) for r in range(6,p+1))) for p in range(6,n)})
def chk(A,name):
    r=Counter(tuple(x+y for x,y in zip(a,b)) for a in A for b in A); D={tuple(x-y for x,y in zip(a,b)) for a in A for b in A}
    print(name,len(A),len(r),len(D),"weight",sum(w(x) for x in r.values() if x>=6),"bound",round(W(len(A)),1))
X=[(1,-2,2),(1,0,-2),(1,2,0),(3,0,2),(5,0,-2),(5,0,0),(5,2,-2)]
chk([(1,0,0)]+X+[tuple(-c for c in x) for x in X],"15pt d=3")
X=[(5,0),(7,0),(3,1),(-1,1),(-5,1)]
for d in (3,4,5):
    P=set()
    for i in range(1,d):
        for x,y in X:
            v=[x]+[0]*(d-1); v[i]=y; P|={tuple(v),tuple(-c for c in v)}
    chk(sorted(P)+[(3,)+(0,)*(d-1)],"glued d=%d"%d)
