"""Independent direct checks, Python 3.9+."""
from itertools import combinations
from collections import Counter

def d(x,y):
    return bin(x^y).count('1')

def visible(S):
    for x,y in combinations(S,2):
        if d(x,y)>2:
            return False
        if d(x,y)==2 and all(x^(1<<i) in S for i in range(9) if (x^y)>>i&1):
            return False
    return True

def ball(n,c):
    return {c} | {c^(1<<i) for i in range(n)}

def half(H,n):
    if len(H)!=4 or not visible(H):
        return False
    x=min(H)
    return all(d(x,y)==2 for y in H-{x}) and all(H-ball(n,c) for c in ball(n,x))

assert not visible({0,1,2,3}) and not visible({0,7})
assert not half({0,3,5},5)
# Three copies of the same half give a false untrimmed local estimate.
assert 2*(3-1)>3
splits={(17+j,15+3-j) for j in range(4)}
assert (19,19) not in splits and (20,15) in splits and (17,18) in splits
print("square, distant pair, partial half and untrimmed estimate rejected")

def extend(S,options):
    if not visible(S):
        return
    yield S
    while options:
        x=options.pop()
        yield from extend(S|{x},[y for y in options if d(x,y)<=2])

for n in range(1,7):
    valid=list(extend({0},[x for x in range(1,1<<n) if d(0,x)<=2]))
    maximal=[S for S in valid if not any(S<T for T in valid)]
    for S in maximal:
        assert any(S==ball(n,c) for c in ball(n,0)) or half(S,n)
    print(n,"maximal sets at zero",len(maximal),"exceptions",sum(half(S,n) for S in maximal))
    if n%2==0:
        for x in range(1<<n):
            for y in range(1<<n):
                assert len(ball(n,x)&ball(n,y))%2==(x==y)
        for H in maximal:
            if half(H,n):
                assert sum(len(ball(n,x)&H)%2 for x in range(1<<n))==4*(n-1)

def check(n,centers,halves):
    special=[set(h) for h in halves]
    assert all(half(h,n) for h in special)
    assert sum(map(len,special))==len(set().union(*special))
    blocks=special+[ball(n,c) for c in centers]
    counts=Counter(x for B in blocks for x in B)
    assert set(counts)==set(range(1<<n))
    private=[sum(counts[x]==1 for x in B) for B in blocks]
    assert min(private)>0
    print(n,len(centers),len(halves),"private",sorted(Counter(private).items()))
    return counts

A=(0,3,5,6)
check(5,[0,1,2,15,23,28,27],[])
check(5,[0,15,25,26,28,23],[A])
check(5,[9,10,20,23],[A,(12,15,29,30),(17,18,24,27)])
check(6,[0,1,2,15,28,23,57,58,59,39,44,52],[])
check(6,[49,23,28,26,41,15,36,34],[A,(56,59,61,62),(39,46,54,63),(1,8,16,25)])
centers=[
    8,18,21,31,38,43,45,57,71,73,92,96,115,124,126,
    129,142,157,161,180,183,186,194,196,208,214,219,232,239,245,
    259,260,285,297,303,304,310,315,330,334,337,343,346,357,362,
    380,391,395,403,408,414,418,428,437,448,461,468,483,486,498,
    505,511]
counts=check(9,centers,[])
assert len(centers)==62
assert sorted(x for x in ball(9,8) if counts[x]==1)==[0,8,10,12,24,40,136,264]
assert Counter(sum(counts[y]==1 for y in ball(9,x)) for x in centers)=={6:40,8:14,10:8}
print("all single deletions fail")
