#!/usr/bin/env python3
"""k caterpillars = k orders of range(n), given as rank lists.  Integers only.
Part 1: the recursive construction.  Part 2: the labels in the proof of the upper bound: at most 2^k points with
equal labels.  Part 3: the lemma on t-2 increasing chains of length t and one of length t-1, over tableaux.  Controls."""
import random,itertools
from check_kappa import grid,cfg,syt,rsk_inverse
def below(P,e):
    """bit masks: points smaller than x in the partial order of type e (signs of P[1:] relative to P[0])"""
    n=len(P[0]); out=[]
    for x in range(n):
        out.append([y for y in range(n) if P[0][y]<P[0][x] and all((p[y]<p[x])==(s>0) for p,s in zip(P[1:],e))])
    return out
def analyse(P):
    """largest configuration (at least 3), and for every type the labels A"""
    n=len(P[0]); best=3; lab=[]; o=sorted(range(n),key=lambda x:P[0][x])
    for e in itertools.product((1,-1),repeat=len(P)-1):
        B=below(P,e); up=[0]*n
        for b in B:
            for y in b: up[y]+=1
        A=[1]*n; W=[0]*n
        for x in o:
            if len(B[x])>=2: A[x]=max([3]+[A[y]+1 for y in B[x] if A[y]>1])
            if A[x]>1: best=max(best,A[x]+min(up[x],2) if up[x]!=1 else A[x]+1)
        if best<4:
            s=[set(b) for b in B]
            if any(len(s[u]&s[v])>=2 for u in range(n) for v in range(u)): best=4
        lab.append(A)
    return best,lab
def outer(P,e,m):
    """letters 1..m-1 in front; letters 1 and m-1 single points, the others copies of P; the pairs in different blocks have type e"""
    n=len(P[0]); blocks=[None]+[P]*(m-3)+[None]; Q=[]
    for i,p in enumerate(P):
        s=1 if i==0 else e[i-1]; size=[1 if b is None else n for b in blocks]; r=[]
        for j in range(len(blocks)):
            off=sum(size[:j]) if s>0 else sum(size[j+1:])
            r+= [off] if blocks[j] is None else [off+v for v in p]
        Q.append(r)
    return Q
def construction(k,m):
    g=grid(m-1,1); n=len(g); P=[list(range(n)),g]+[list(range(n))]*(k-2)       # inner part: types (+,..) and (-,+,..)
    for e in itertools.product((1,-1),repeat=k-1):
        if any(s<0 for s in e[1:]): P=outer(P,e,m)
    return P
def largest_class(lab,m):
    c={}
    for v in zip(*lab):
        a=tuple(min(x,m-2) for x in v); c[a]=c.get(a,0)+1
    return max(c.values())
if __name__=='__main__':
    rg=random.Random(11)
    for _ in range(300):
        n=rg.randrange(4,40); p=list(range(n)); rg.shuffle(p); assert analyse([list(range(n)),p])[0]==cfg(p)
    print('both programs agree for k=2: 300 random permutations')
    print('PART 1: k m n | largest configuration (must be m-1) | largest class, bound 2^k')
    for k,m in ((2,4),(2,5),(2,6),(3,4),(3,5),(3,6),(3,7),(4,4),(4,5)):
        P=construction(k,m); assert all(sorted(p)==list(range(len(p))) for p in P); b,lab=analyse(P); n=len(P[0])
        N=(m-3)*(m+1)
        for _ in range(2**(k-1)-2): N=(m-3)*N+2
        assert n==N and b==m-1; q='-' if m<5 else largest_class(lab,m); assert m<5 or q<=2**k; print(k,m,n,'|',b,'|',q,2**k)
    w={}
    for _ in range(400):
        k=rg.choice((2,3,4)); n=rg.randrange(20,120); base=list(range(n)); P=[base]
        for _ in range(k-1):
            p=base[:]; c=rg.choice((1,2,4,n))
            if c==n: rg.shuffle(p)
            else: p=sorted(p,key=lambda x:(x%c,x//c if c==1 else -(x//c)))
            r=[0]*n
            for i,x in enumerate(p): r[x]=i
            P.append(r)
        b,lab=analyse(P); m=max(5,b+1); q=largest_class(lab,m); assert q<=2**k; w[k]=max(w.get(k,0),q)
    print('PART 2: 400 random tuples, largest class by k',dict(sorted(w.items())))
    print('PART 3: t, permutations of shape (t^(t-2),t-1), smallest configuration (must be at least t+1); control: shape (t^(t-2),t-2)')
    for t in (3,4,5,6,7):
        s=(t,)*(t-2)+(t-1,); c=(t,)*(t-2)+(t-2,); z={3:200,4:3000,5:600,6:150,7:40}[t]
        f=lambda s:min(cfg(rsk_inverse(syt(s,rg),syt(s,rg))) for _ in range(z))
        a=f(s); assert a>=t+1; print(t,z,a,f(c))
