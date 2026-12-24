"""exact identities for the slack, tested on random graphs (not regular in general) with random codes; D = sum over S of (Delta - deg), X = excess of non-detectors"""
import random,sys
def rnd(n,D,rng):
    A=[set() for _ in range(n)]
    for _ in range(12*n*D):
        a,b=rng.sample(range(n),2)
        if len(A[a])<D and len(A[b])<D and b not in A[a]:A[a].add(b);A[b].add(a)
    return A
def ok(A,S,k):
    n=len(A);N=[(A[v]|{v})&S for v in range(n)];lo=3 if k=='ERR' else 2
    if min(map(len,N))<lo:return False
    for u in range(n):
        for v in range(u):
            a,b=len(N[u]-N[v]),len(N[v]-N[u])
            if (max(a,b)<2) if k=='DET' else a+b<lo:return False
    return True
rng=random.Random(5);cnt={};seen={}
for t in range(int(sys.argv[1])):
    D=rng.choice((3,4,5,6));n=rng.randrange(8,24);A=rnd(n,D,rng);D=max(map(len,A))
    for k in ('RED','DET','ERR'):
        S=set(range(n))
        if not ok(A,S,k):continue
        o=list(S);rng.shuffle(o)
        for v in o[:rng.randrange(n+1)]:
            if ok(A,S-{v},k):S.discard(v)
        s=len(S);x=[len((A[v]|{v})&S) for v in range(n)];def_=sum(D-len(A[v]) for v in S);low=3 if k!='RED' else 2
        H={v:A[v]&S for v in S};hi=[v for v in S if len(H[v])>=3];h=len(hi);K=sum(len(H[v]) for v in hi);e=sum(len(H[v]&set(hi)) for v in hi)//2
        X=sum(max(x[v]-low,0) for v in range(n) if v not in S)
        if k=='RED':
            E=sum(map(len,H.values()))//2;d=(2*D+1)*s-4*n;r=2*def_+2*X+4*E-3*s
        if k=='DET':
            a=sum(len(H[v])==1 for v in S);n2=sum(y==2 for y in x);d=(6*D+7)*s-18*n;r=6*def_+3*(s-2*n2)+5*(K-3*h)+(h-a)+2*e+6*X
        if k=='ERR':d=(5*D+3)*s-15*n;r=5*def_+4*(K-3*h)+2*e+5*X
        assert d==r,(k,d,r);cnt[k]=cnt.get(k,0)+1;seen[k,D]=min(seen.get((k,D),999),d)
print('identities hold for',cnt,'least slack seen',seen)
