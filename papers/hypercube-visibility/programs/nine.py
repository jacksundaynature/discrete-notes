"""Finite checks for the dimension-nine bound. Python 3.9 or later."""
import sys
from itertools import combinations
from collections import Counter

X = (0,255,27,291,195,45,149,325,393,113,78,54,390,170,338,284,228,216,360,432)
Y = (3,269,282,308,57,326,85,360,111,371,144,407,165,427,190,449,204,219,226,509)
Z = (0,54,57,85,111,165,204,226,269,326,360,371,427,432,449,509,90,147,414)

weight=[bin(i).count("1") for i in range(512)]

def dist(x,y):
    return weight[x^y]

even = [x for x in range(512) if bin(x).count("1")%2 == 0]
odd = [x^1 for x in even]
near = [{x^m for m in even if bin(m).count("1")==2} for x in range(512)]

def valid(C):
    return all(x in even for x in C) and all(dist(x,y)>=4 for x,y in combinations(C,2))

def signature(C):
    assert valid(C)
    profile = {y:tuple(sum(dist(y,z)==j for z in C) for j in (4,8)) for y in C}
    return tuple(sorted(tuple(sorted((dist(x,y),profile[y]) for y in C)) for x in C))

def types():
    big = {signature(c):set(c) for c in (X,Y)}
    small = {}
    def add(c):
        small.setdefault(signature(c),c)
    for c in big.values():
        for x in c:
            add(c-{x})
    counts = [len(small)]
    for _ in range(4):
        for c in list(small.values()):
            for x in c:
                other = c-{x}
                for y in near[x]:
                    if not near[y] & other:
                        add(other | {y})
        counts.append(len(small))
    add(set(Z))
    print("deletions and four rounds",counts,"with last seed",len(small))
    assert (len(small),len(big))==(33,2)
    # One-word changes in the length-nine codes of size 18.
    codes={}
    for c in small.values():
        for x in c:
            a=c-{x}
            codes.setdefault(triangles(a),a)
    queue=list(codes.values())
    print("size 18 after deletion",len(queue))
    visited=set()
    for c in queue:
        forbidden=set().union(*(near[x] for x in c))
        free=set(even)-forbidden-c
        for x in sorted(c):
            rest=c-{x}
            for y in near[x] | free:
                if not near[y] & rest:
                    new=rest | {y}
                    frozen=frozenset(new)
                    if frozen in visited:
                        continue
                    visited.add(frozen)
                    key=triangles(new)
                    if key not in codes:
                        codes[key]=new
                        queue.append(new)
    print("size 18 after closure",len(queue))
    assert len(queue)==2041
    return queue,small.values(),big.values()

# A base-32 digit for each ordered pair of nonzero distances.
def digit(a,b):
    if not a or not b:
        return 0
    return 32**(3*(a//2-2)+(b//2-2))

contribution=[[digit(i,j) if i in (4,6,8) and j in (4,6,8) else 0
               for j in weight] for i in weight]

def triangles(C):
    assert valid(C)
    rows=[]
    for x in C:
        row=[]
        for y in C:
            counts=sum(contribution[x^z][y^z] for z in C)
            row.append((dist(x,y),counts))
        rows.append(tuple(sorted(row)))
    return tuple(sorted(rows))

def choices(C,U):
    for x in C:
        for y in near[x] & U:
            if near[y] & C == {x}:
                yield x,y

# Is there a clique of size goal in the compatibility graph?
def has_clique(adj,goal):
    def extend(mask,k):
        if k==0:
            return True
        if bin(mask).count("1")<k:
            return False
        order=[]
        left=mask
        color=0
        while left:
            color+=1
            available=left
            while available:
                i=available.bit_length()-1
                order.append((i,color))
                left ^= 1<<i
                available &= left & ~adj[i]
        for i,bound in reversed(order):
            if bound<k:
                return False
            if extend(mask & adj[i],k-1):
                return True
            mask ^= 1<<i
        return False
    return extend((1<<len(adj))-1,goal)

def flexible(C,U,cap):
    options=list(choices(C,U))
    adj=[sum(1<<i for i,(u,v) in enumerate(options) if u!=x and dist(v,y)>=4)
         for x,y in options]
    return next(k for k in range(cap,-1,-1) if has_clique(adj,k))

def compatible(U,target):
    # Clique search on the words, with a separate emission at each requested size.
    words=sorted(U)
    adj=[sum(1<<j for j,y in enumerate(words) if dist(x,y)>=4) for x in words]
    def visit(mask,C):
        if len(C)==target:
            yield C
            return
        left=mask
        parts=0
        while left:
            parts+=1
            group=left
            while group:
                i=group.bit_length()-1
                left ^= 1<<i
                group &= left & ~adj[i]
            if parts+len(C)>=target:
                break
        else:
            return
        while bin(mask).count("1")+len(C)>=target:
            i=mask.bit_length()-1
            mask ^= 1<<i
            yield from visit(mask&adj[i],C | {words[i]})
    yield from visit((1<<len(words))-1,set())

assert not valid(X+(3,))
assert flexible(set(X),set(even),2)==1
assert flexible(set(Y),set(even),2)==0
print("bad word and two simultaneous changes in X rejected")

# At total 39 the smaller side can change if we ignore the larger side.
smaller = set(Y) - {509}
larger = {319,22,44,64,122,138,157,179,199,233,244,273,290,331,348,357,388,440,466,494}
assert valid(tuple(smaller)) and valid(tuple(x ^ 1 for x in larger))
assert min(dist(x,y) for x in smaller for y in larger) == 3
assert (308,500) in set(choices(smaller,set(even)))
assert dist(500,244) == 1 and 244 in larger
available = {x for x in even if all(dist(x,y)>=3 for y in larger)}
assert smaller <= available and not list(choices(smaller,available))
print("19 + 20: 308 to 500 works alone, no change with the larger side fixed")

unrestricted = {18:6, 19:3, 20:1}
restricted = {(19,18):2, (19,19):1, (20,16):4, (20,17):2,
              (20,18):1, (20,19):0, (20,20):0}
rigid_first = {(20,19), (20,20)}
holes=open(sys.argv[1],"w")
for family in types():
    freq=Counter()
    m=len(next(iter(family)))
    targets=[size for first,size in restricted if first==m]
    totals={size:Counter() for size in targets}

    for S in family:
        H=set(odd)-{x^(1<<i) for x in S for i in range(9)}
        assert len(H)==256-9*m
        F=flexible(S,set(even),7)
        freq[F]+=1
        assert F <= unrestricted[m]
        if m==20:
            print(m,*sorted(H),file=holes)
        for size in totals:
            for R in compatible(H,size):
                f=flexible(R,H,5)
                totals[size][f]+=1
                assert f <= restricted[m,size]
                if (m,size) in rigid_first:
                    assert F==0

    if m==20:
        assert totals[20]==Counter({0:1})
    print(m,"F",sorted(freq.items()),flush=True)
    for size,row in totals.items():
        print("R",size,sorted(row.items()),flush=True)



holes.close()
# A coordinate permits choices of how many crossing pairs point left.
# Check necessary conditions for each of the ten coordinates.
def side(x,y,r,s):
    # r changes on the first side, s in its holes. Test both orientations
    # in allowed(), applying each ordered bound only on its own domain.
    if max(x,y)>20:
        return False
    if x in unrestricted and r>unrestricted[x]:
        return False
    if x==20 and s>10:
        return False
    if (x,y) in restricted and s>restricted[x,y]:
        return False
    return (x,y) not in rigid_first or r==0

assert side(19,20,1,0) and not side(20,19,0,1)

def allowed(a,f,h):
    for p in range(f-h+1):
        q=f-h-p
        for u in range(p,a-h-q+1):
            v=a-h-u
            if all(side(u+j,v+h-j,p,q) and side(v+h-j,u+j,q,p)
                   for j in range(h+1)):
                return True
    return False

for a in range(32,41):
    possible=[]
    for f in range(55-a):
        hs=[h for h in range(min(f,40-a)+1) if allowed(a,f,h)]
        if hs and 10*min(hs)<=2*f<=10*max(hs):
            possible.append(f)
    print(a,"maximum passing necessary tests",max(possible,default=None))
    assert possible
    assert (3*a+max(possible)<=116 if a<=38 else max(possible)==0)

for k in range(59,62):
    print("colors",k,"exception range",62-k,(7*k-396)//3)
assert 10*58<396+3*62
