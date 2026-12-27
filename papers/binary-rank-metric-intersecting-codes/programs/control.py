from collections import Counter
def mul(x,y):
    z=0
    while y:
        if y&1: z^=x
        x=(x<<1)^(91 if x&32 else 0)
        y>>=1
    return z
a=[1]
for i in range(63): a.append(mul(a[-1],2))
assert a[-1]==1 and len(set(a))==63
G=[[1,0,0,54,18,26,32,22,19],[0,1,0,59,12,50,49,57,5],[0,0,1,29,56,34,61,44,54]]
G=[r[:3]+[a[i] for i in r[3:]] for r in G]
def words():
    for i in range(3):
        for j in range(64 if i<2 else 1):
            for k in range(64 if i==0 else 1):
                yield [x^mul(y,j)^mul(z,k) for x,y,z in zip(G[i],G[(i+1)%3],G[(i+2)%3])]
def span(b):
    s=[0]
    for v in b: s += [x^v for x in s]
    return set(s)
def supports(c):
    rows=[sum(((x>>i)&1)<<j for j,x in enumerate(c)) for i in range(6)]
    R=span(rows)
    # Low six bits store the image, higher bits the input vector.
    B=span([x^(64<<i) for i,x in enumerate(c)])
    return R-{0},{x>>6 for x in B if x&63==0}
C=list(words())
def test(W,n):
    R,K=zip(*(supports(c) for c in W))
    print("length", n, "rank counts", sorted(Counter(len(r).bit_length() for r in R).items()))
    counts=Counter()
    for i in range(len(R)):
        for j in range(i):
            d=R[i].isdisjoint(R[j])
            g=len(K[i])*len(K[j])==2**n*len(K[i]&K[j])
            counts[d,g]+=1
    print("pairs", sum(counts.values()), "disjoint", counts[True,True],
          "disagreements", counts[True,False]+counts[False,True])
assert len(span([x+64*y+4096*z for x,y,z in zip(*G)]))==512
test(C,9)
test([c[:-1] for c in C],8)
