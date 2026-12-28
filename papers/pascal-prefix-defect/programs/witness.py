from math import gcd, lcm, prod, comb
from fractions import Fraction
import sys

def test(ok):
    if not ok:
        raise ArithmeticError("witness check failed")

def read(name):
    with open(name) as f:
        for line in f:
            n,d,x,b,a=map(int,line.split())
            yield n,d,x,b,a

T=37792
E=[5399,6299,7559,7561,12601,18899,18911,18913,18917,18919]
limit=4*18829+40
step=[1]*(limit+1)
for p in range(2,limit+1):
    if step[p]==1:
        for i in range(p,limit+1,p):
            step[i]=0
        q=p
        while q<=limit:
            step[q]=p
            q*=p
step=[max(1,z) for z in step]

def L(x):
    return prod(step[1:x+1])

def prefix(n):
    # At x = i*q+n a power becomes absent. At (i+1)*q it returns.
    stop=4*n+40
    start=2*n-1
    events={}
    returns={}
    for q,p in enumerate(step[:stop+1]):
        if p==1 or q<=n:
            continue
        for a in range(q+n,stop+1,q):
            events[a]=events.get(a,1)*p
            y=a-n+q
            returns[y]=returns.get(y,1)*p
    value=L(start)
    best=value//start
    row=start
    for x in range(start+1,stop+1):
        if step[x]>1:
            value*=step[x]
        value*=returns.get(x,1)
        if x in events:
            test(value%events[x]==0)
            value//=events[x]
        if value<best*x:
            test(value%x==0)
            best=value//x
            row=x
    test(comb(stop,n-1)>best)
    return best,row

def direct(x,b):
    c=v=1
    for k in range(1,b):
        c=c*(x-k)//k
        # Maintain lcm / c by cancelling only the small denominator.
        a=v*(k)
        v=a//gcd(a,x-k)
    return v*c

B=L(T)//(T*prod(E))
test(B*T*prod(E)==L(T))
c=v=1
num,den=B,1
bad=[]
even=0
for k in range(T//2):
    if k:
        c=c*(T-k)//k
        num*=k
        den*=T-k
        g=gcd(num,den)
        num//=g
        den//=g
    even+=int(den==1 and num%2==0)
    if den!=1:
        bad.append(k)
    else:
        if v!=B and v%c:
            v=lcm(v,c)
    if k in (18870,18871,18872):
        test(v==B and k+1-len(bad)==k+1-42)
test(bad==[5398,6297,6298,*range(7548,7561),10797,*range(12590,12601),
           *range(15109,15122),16196,*range(18873,18896)])
test(len(bad)==65 and 12600 in bad and 12601 not in bad)
test(even==18319)
print("available",T//2-len(bad),"at half cost",even)
for n in (18829,18830,18831):
    count=n+41-sum(k<n+41 for k in bad)
    test(count==n-1)
    print("cap 41 at witness cost",n,count)
for n,d,x,b,a in read(sys.argv[1]):
    if 18829<=n<=18831:
        test(x==T and d==42 and b==T*prod(E) and L(2*n-1)*a==L(T))
    if n in (1158,5025,18829,2552,2553,2554):
        u,y=prefix(n)
        cost=L(2*n-1)*a//b
        test(u==direct(y,n))
        print("prefix",n,y,Fraction(u,cost))
        if n==18829:
            test(y==37662 and u>14503*B and comb(62999,n-1)>u)
        if n==1158:
            test(u==cost and u<lcm(*range(1,2319))//(2318*773))
        if n==5025:
            test(u>cost and cost==L(10054)//(10054*2011))
for name in sys.argv[2:]:
    for n,d,x,b,a in read(name):
        z,e,y,f,g=list(read(sys.argv[1]))[n-1]
        test(z==n and a*f>b*g)
        print("cap",n,d,x,Fraction(a*f,b*g))
