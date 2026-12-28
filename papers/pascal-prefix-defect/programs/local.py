from math import comb, lcm, prod, gcd
from itertools import combinations

def test(ok):
    if not ok:
        raise ValueError("comparison failed")

primes = []
powers = set()
for i in range(2, 20100):
    if all(i%p for p in primes if p*p<=i):
        primes.append(i)
        q=i*i
        while q<=20100:
            powers.add(q)
            q*=i

def top(x,p):
    a=1
    while x>=p:
        x,b=divmod(x,p)
        a*=p-b
    return x*a

def small(x,h):
    for p in primes:
        if p*p>x:
            break
        q=p
        while q*p<=x:
            q*=p
        if x%q and top(x,p)<=2*h:
            return True
    return False

def isolate(n,H,legacy=False):
    marks=[(t,j,t//j) for t in range(2*n,2*n+2*H+1-legacy) for j in range(1,H+2)
           if t%j==0 and t//j>H+1 and t//j in prime_set]
    if len(marks)!=1:
        return
    t,j,p=marks[0]
    if not (3<=j<=t-2*n<=H and 2*n>(H+1)**2 and p*(t-1)>2*n-1+H):
        return
    if any(small(x,H//2 if legacy else (x+1)//2-n) for x in range(2*n-1,2*n+H)):
        return
    return t,j,p

def direct(n,H):
    # Use coefficient ratios for small primes and residue intervals for large ones.
    winners=[]
    for x in range(2*n-1,2*n+H):
        m=(x+1)//2
        row=lcm(*range(1,x+1))//x
        masks=[]
        for p in primes:
            if p>=x:
                break
            if p*p<=x:
                v=0
                z=0
                q=p
                while q<=x:
                    z+=int(x%q!=0)
                    q*=p
                if not z:
                    continue
                count=0
                for k in range(1,m):
                    a,b=x-k,k
                    while a%p==0:
                        v+=1
                        a//=p
                    while b%p==0:
                        v-=1
                        b//=p
                    count+=int(v==z)
                    if count>m-n:
                        break
                test(count>m-n)
            elif x%p:
                # Stop as soon as h+1 positions have been found.
                holes=[]
                for k in range(x%p,m,p):
                    holes.extend(range(k,min(k+p-x%p,m,k+m-n+1)))
                    if len(holes)>m-n:
                        break
                if len(holes)<=m-n:
                    masks.append((p,set(holes)))
        for i in range(len(masks)+1):
            for S in combinations(masks,i):
                U=set().union(*(s for p,s in S))
                if len(U)<=m-n:
                    end=next(k for k in range(n-1,m) if k+1-sum(u<=k for u in U)>=n)
                    winners.append((row//prod(p for p,s in S),end+1-n,x))
    best=min(winners)
    return best,[a[2] for a in winners if a[0]==best[0]]

prime_set=set(primes)
for x in range(3,201):
    m=(x+1)//2
    c=[comb(x-1,k) for k in range(x)]
    v=1
    for b in range(1,m+1):
        v=lcm(v,c[b-1])
        test(v*x==lcm(*range(x-b+1,x+1)))
    for p in primes:
        if p>x:
            break
        q=p
        while q*p<=x:
            q*=p
        if x%q:
            a=q//gcd(q,x)
            test(sum(y%a==0 for y in c)==top(x,p))
print("Prefix and maximum counts through x=200 agree")
test(top(90,7)==2 and 98-90>2)
test([k for k in range(45) if comb(89,k)%49==0]==[41])
print("Rejected higher-power proximity at x=90, p=7, h=1")
test(top(7,5)==3 and sum(comb(6,k)%5==0 for k in range(4))==2)
print("Rejected rounding down at x=7, p=5")
for j in (3,4,5,6,7,8,12,17):
    x=j*101-1
    kset=[k for k in range((x+1)//2) if comb(x-1,k)%101==0]
    test(len(kset)==j//2 and sum(k<(x+1)//2-1 for k in kset)==(j-1)//2)
print("Central-hole control for eight multipliers passed")
for X in (1000,5000):
    for H in (5,9,14):
        count=old=short=0
        for n in range(X,2*X):
            old+=int(isolate(n,H,True) is not None)
            data=isolate(n,H)
            if data is None:
                continue
            t,j,p=data
            if any(u in powers for u in range(2*n,t)):
                continue
            short+=1
            best,rs=direct(n,H)
            test(best==(lcm(*range(1,t))//((t-1)*p),(j-1)//2,t-1) and rs==[t-1])
            extra=[u for u in range(t,2*n+2*H+1) if u in powers]
            if extra:
                test((n,H,t,j,p,extra)==(9380,5,18764,4,4691,[137**2]))
                print("short exclusion only",n,H,extra,best[1:])
                continue
            count+=1
        print("closed",X,H,count,"short",short,"earlier filter",old)
test(isolate(1158,5) is None and isolate(1158,5,True) and 1163 in prime_set)
for n in (1158,5025):
    b,rs=direct(n,5)
    test(b[1:]==((1,2318) if n==1158 else (2,10054)))
    print("window",n,b[1:])

# Exact diagonalization at finite cutoffs, including a wrong sign control.
from fractions import Fraction as Q
for Y in (10,30,80):
    for M in (2,6,70,210):
        R={}
        for d in range(1,Y+1):
            if gcd(d,M)>1 or any(d%q==0 for q in powers if q<=d):
                continue
            ps=[p for p in primes if p<=d and d%p==0]
            R[d]=(Q(2**len(ps),d),prod(Q(2,p-2) for p in ps),(-1)**len(ps))
        G=sum(h for g,h,mu in R.values())
        w={d:mu*sum(t for m,(u,t,v) in R.items() if m%d==0)/(g*G)
           for d,(g,h,mu) in R.items()}
        test(w[1]==1 and all(abs(a)<=d for d,a in w.items()))
        def form(lam):
            return sum(lam[d]*lam[e]*R[d][0]*R[e][0]/R[gcd(d,e)][0]
                       for d in R for e in R)
        test(form(w)==1/G)
        if len(R)>1:
            test(form({d:abs(a) for d,a in w.items()})!=1/G)
print("Twelve finite sieve forms agree, unsigned weights rejected when nontrivial")
