from itertools import combinations as comb, combinations_with_replacement as rep, product
from functools import lru_cache

def matrices(a,b,rows=()):
    if len(rows)==a:
        yield rows
        return
    cols=[tuple(m>>j&1 for m in rows) for j in range(b)]
    for m in range((rows[-1] if rows else 2**b-1),-1,-1):
        if not b-3<=bin(m).count("1")<=3:
            continue
        new=[col+((m>>j)&1,) for j,col in enumerate(cols)]
        if new==sorted(new) and all(len(rows)-2<=sum(x)<=3 for x in new):
            yield from matrices(a,b,rows+(m,))

def start(M,b):
    a=len(M)
    lines=[{0} for i in range(a)]+[{1} for _ in range(b)]
    p=4
    for i,m in enumerate(M):
        for j in range(b):
            if m>>j&1:
                lines[i].add(p)
                lines[a+j].add(p)
                p+=1
    for L in lines:
        while len(L)<4:
            L.add(p)
            p+=1
    return lines,p

def add(lines,p,color,count):
    needs=[F|G for F,G in comb(lines,2) if F.isdisjoint(G)]
    options=[]
    for k in range(1,4):
        for t in comb(range(4,p),k):
            s=set(t)
            if all(not s.isdisjoint(U) for U in needs) and all(len(s&L)<=1 for L in lines):
                options.append(s)
    def choose(index,used,fresh,new):
        if len(new)==count:
            yield lines+new,fresh
            return
        for j in range(index,len(options)):
            s=options[j]
            if s.isdisjoint(used):
                end=fresh+3-len(s)
                yield from choose(j+1,used|s,end,new+[s|{color}|set(range(fresh,end))])
    yield from choose(0,set(),p,[])

def bound(v,edges,V):
    at=[L for L in edges if v in L]
    pool=V.difference(*at)
    obligations=[]
    for L in at:
        other=[K for K in edges if v not in K and K&L]
        obligations.extend((F|G)&pool for F,G in comb(other,2) if F.isdisjoint(G))
    if not obligations:
        return 8
    def hit(U,needs,k):
        if not needs:
            yield frozenset()
        elif k:
            T=min(needs,key=len)
            for y in T:
                rest=U.difference(*(L for L in edges if y in L))
                for R in hit(rest,[S&rest for S in needs if y not in S],k-1):
                    yield R|{y}
    traces=list(set(hit(pool,obligations,3)))
    def pack(i,taken):
        return max([0]+[1+pack(j+1,taken|traces[j]) for j in range(i,len(traces))
                        if taken.isdisjoint(traces[j])])
    return min(8,len(at)+pack(0,set()))

def w(d):
    return 420//d if d<8 else 0

@lru_cache(None)
def low(d):
    return min(12*(sum(map(w,t))-315)//sum(u>=6 for u in t)
               for t in product(*[(z,5) if z>=6 else (z,) for z in d[1:]],(d[0],)))

def test(ds,lines,p):
    edges=[set(range(4))]+lines
    U=list(ds)+[bound(v,edges,set(range(4,p))) for v in range(4,p)]
    base=12*(sum(map(w,ds))-315)//sum(z>=6 for z in ds)
    for x,z in enumerate(ds):
        if z>=6:
            value=base+sum(low((z,)+tuple(sorted(U[v] for v in L-{x}))) for L in lines if x in L)
            assert value>0
            yield value

for data in rep(range(2,8),4):
    if sum(map(w,data))>=315:
        continue
    ds=data[::-1]
    a,b,c,d=[z-1 for z in ds]
    count=0
    best=10**6
    for M in matrices(a,b):
        X,p=start(M,b)
        for Y,h in add(X,p,2,c):
            for Z,j in add(Y,h,3,d):
                count+=1
                best=min(best,*test(ds,Z,j))
    print(ds,count,best,flush=True)
