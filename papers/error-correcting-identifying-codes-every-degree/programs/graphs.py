"""Whole graphs from cert.json, checked from the definition of ERR:IC.  Not used in the proof.
Only for degrees where t' = 2D-1 (mod 4), since bbg.py gives perfect Langford sequences only in this class.
usage: graphs.py d1 d2 step   -> for each d in range, admissible n just above N(d) and some with s up to 2d+18"""
import sys,json,random
from itertools import combinations
import bbg, check_cert as cc
cert={(C['R'],C['e'],C['c']):C for C in json.load(open('../data/cert.json'))}
def F(d,n):
    q=5*d+3;s=-(-15*n//q);return s+1 if q*s-15*n in (1,3) else s
def build_short(C,m):
    """the family of check_cert for m columns: the last region is prolonged"""
    G=C['gadgets'];R,P=C['R'],C['P'];D=R+4;k=P//5;lay=[];col=0;kept=set()
    for i,g in enumerate(G):
        kept|={col+x for x in range(g['e'])}
        if i<len(G)-1:
            n=7
            while (n-(G[i+1]['m']-G[i+1]['W']))%k:n+=1
        else:n=m-col-g['W']
        lay.append((col,col+g['W'],col+g['W']+n));col+=g['W']+n
    assert col==m;s,T,ids=cc.graph(kept,m);pos=lambda c:s if c==m else ids['a',c];S=[];Q=[]
    for g,(c0,c1,c2) in zip(G,lay):
        for x,y,z in C['pattern']:
            for b in range(pos(c1),pos(c2)-z,P):S.append(frozenset((b+x,b+y,b+z)))
        s0=5*g['m']-g['e'];p0=5*g['W']-g['e'];mid=p0+(s0-p0)//2;sh=lambda x:(pos(c0)+(x if x<mid else x-s0))%s
        S+=[frozenset(map(sh,t)) for t in g['triples']];Q+=[frozenset(map(sh,t)) for t in g['fours']]
    return s,T,S,Q
def one(d,n,Rs):
    s=F(d,n);q=5*d+3;delta=q*s-15*n;assert n*d%2==0 and s>=2*d+1
    e=-s%5;assert (delta-2*e)%5==0;X=(delta-2*e)//5;m=(s+e)//5;assert 0<=X<=d+3
    t=(d-3)//3;r=d-3-3*t;R=None
    for R in Rs:
        j=(R-r)//3;D=R+4;tp=t-j
        if R%3==r and tp>=2*D-1 and (tp-2*D+1)%4==0:break
    else:return None
    s1,T,S,Q=build_short(cert[R,e,m%(cert[R,e,0]['P']//5)],m);assert s1==s
    L=[frozenset((x,(x+a)%s,(x+c)%s)) for a,b,c in bbg.triples(D,tp) for x in range(s)]
    rng=random.Random(d*n);rng.shuffle(L);y=(X-len(Q))//3;assert (X-len(Q))%3==0 and y>=0
    w=[x for A in L[:y] for x in A];L=L[y:];en=[];hit=[[] for _ in range(s)];i=0
    for v in w:                                         # Lemma 5
        i=next(i for i in range(len(L)) if L[i] and v not in L[i] and all(len(L[i]&B)<2 for B in en))
        en.append(L[i]|{v});L[i]=None
    A=S+Q+[x for x in L if x]+en;assert len(A)==n-s,(len(A),n-s)
    nb=[set(T[u])-{u} for u in range(s)]+[set(x) for x in A]
    for i,x in enumerate(A):
        for u in x:nb[u].add(s+i)
    # edges outside S (Havel-Hakimi)
    import heapq
    h=[(-(d-len(x)),s+i) for i,x in enumerate(A)];heapq.heapify(h)
    while h:
        k,v=heapq.heappop(h);k=-k
        if k==0:continue
        o=[heapq.heappop(h) for _ in range(k)]
        for a,u in o:assert a<0;nb[u].add(v);nb[v].add(u);heapq.heappush(h,(a+1,u))
    # the definition, from the graph only
    assert len(nb)==n and all(len(x)==d and v not in x for v,x in enumerate(nb)) and all(v in nb[u] for v in range(n) for u in nb[v])
    TT=[frozenset(x for x in nb[v]|{v} if x<s) for v in range(n)];assert min(map(len,TT))>=3
    at=[[] for _ in range(s)]
    for v,x in enumerate(TT):
        for u in x:at[u].append(v)
    for l in at:
        for a,b in combinations(l,2):assert len(TT[a]^TT[b])>=3
    return R,s,delta,X,e
if __name__=='__main__':
    a,b,st=map(int,sys.argv[1:4]);cnt=0;seen=set()
    for d in range(a,b+1,st):
        n=1
        lo,hi=1,d*d
        while lo<hi:                                    # largest n with F<=2d
            mid=(lo+hi+1)//2
            if F(d,mid)<=2*d:lo=mid
            else:hi=mid-1
        ns=[]
        for h in (1,2,3,4,5,6,9,14,18):                 # sizes 2d+h: smallest and largest admissible n of that size
            z=[x for x in range(lo+1,lo+8*d) if x*d%2==0 and F(d,x)==2*d+h]
            if z:ns+=[z[0],z[-1]]
        for n in ns:
            x=one(d,n,(6,9,7,13,8,11))
            if x is None:break
            cnt+=1;seen.add((x[0],x[4]));print(d,n,'R %d s %d slack %d X %d e %d ok'%x,flush=True)
    print('graphs checked',cnt,'(R,e) seen',len(seen))
