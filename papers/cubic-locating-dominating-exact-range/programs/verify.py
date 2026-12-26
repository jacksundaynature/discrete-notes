"""Proof checks for n0(3) of DET:LD and ERR:LD (cubic graphs).  Standard library only; does not use cond.h or nauty.
1. All labelled cubic graphs on n=4,6,8 vertices with N(0)={1,2,3} (every cubic graph is isomorphic to one of them, also disconnected ones):
   least sizes of DET:LD and ERR:LD over all subsets.
2. The witnesses in ../output/witnesses.txt (graph6 and S): cubic, |S|=F(3,n), conditions hold; control: S minus one detector fails.
   All witness graphs are connected (used for the corollary); control: K4+K4 is found to be disconnected.
3. F(n)=F(n-10)+6 (DET:LD) and F(n)=F(n-12)+9 (ERR:LD) for even n; disjoint unions built for all even n<=60 and checked.
Conditions: the characterizations of AMR-2026-079, Section 1 (Jean and Seo).  Exit status 1 if anything fails."""
import itertools,sys
def g6(s):
    n=ord(s[0])-63;bits=[]
    for ch in s[1:]:
        v=ord(ch)-63;bits+=[(v>>(5-i))&1 for i in range(6)]
    A=[set() for _ in range(n)];b=0
    for j in range(1,n):
        for i in range(j):
            if bits[b]:A[i].add(j);A[j].add(i)
            b+=1
    return n,A
def det(n,A,S):
    B=[A[v]&S for v in range(n)]
    if any(len((A[v]|{v})&S)<2 for v in range(n)):return False
    for u in range(n):
        for v in range(n):
            if u==v:continue
            iu,iv=u in S,v in S
            if iu and iv and B[u]==B[v]:return False
            if iu and not iv and not(len(B[v]-B[u])>=2 or not B[u]<=B[v]):return False
            if not iu and not iv and not(len(B[u]-B[v])>=2 or len(B[v]-B[u])>=2):return False
    return True
def err(n,A,S):
    B=[A[v]&S for v in range(n)]
    if any(len((A[v]|{v})&S)<3 for v in range(n)):return False
    return all(len((B[u]^B[v])-{u,v})>=3-len({u,v}&S) for u in range(n) for v in range(u+1,n))
KIND={'DET':det,'ERR':err}
def F(K,n):
    q=5 if K=='DET' else 4;s=-(-3*n//q);e=q*s-3*n
    return s+(K=='DET' and s%2==1 and e<=1)
def cubic_labelled(n):
    A=[set() for _ in range(n)];A[0]={1,2,3}
    for w in (1,2,3):A[w].add(0)
    out=[]
    def rec(v):
        while v<n and len(A[v])==3:v+=1
        if v==n:out.append([set(a) for a in A]);return
        c=[w for w in range(v+1,n) if len(A[w])<3 and w not in A[v]];r=3-len(A[v])
        for C in itertools.combinations(c,r):
            for w in C:A[v].add(w);A[w].add(v)
            rec(v+1)
            for w in C:A[v].discard(w);A[w].discard(v)
    rec(1);return out
bad=0
for n in (4,6,8):
    gs=cubic_labelled(n)
    for K,f in KIND.items():
        best=min((min((r for r in range(n+1) if any(f(n,A,set(S)) for S in itertools.combinations(range(n),r))),default=None) or 99) for A in gs)
        print('all cubic graphs n',n,'labelled',len(gs),K+':LD least size',best if best<99 else 'none','F',F(K,n),'attained' if best==F(K,n) else 'not attained')
def connected(A):
    seen={0};todo=[0]
    while todo:
        for w in A[todo.pop()]:
            if w not in seen:seen.add(w);todo.append(w)
    return len(seen)==len(A)
W={};conn=0
for l in open(sys.argv[1] if len(sys.argv)>1 else '../output/witnesses.txt'):
    K,n,g,m=l.split();n=int(n);N,A=g6(g);S={i for i in range(N) if int(m,16)>>i&1}
    ok=N==n and all(len(a)==3 for a in A) and len(S)==F(K,n) and KIND[K](N,A,S);ctl=not KIND[K](N,A,S-{min(S)})
    print('witness',K,'n',n,'ok',ok,'control rejected',ctl);bad|=not(ok and ctl);W[(K,n)]=(A,S);conn+=connected(A)
print('witness graphs connected',conn,'of',len(W));bad|=conn!=len(W)
k44=[{w for w in range(v//4*4,v//4*4+4) if w!=v} for v in range(8)];rej=all(len(a)==3 for a in k44) and not connected(k44)
print('control: disconnected cubic graph K4+K4 found disconnected',rej);bad|=not rej
need={'DET':range(8,17,2),'ERR':range(10,21,2)}
for K,R in need.items():
    miss=[n for n in R if (K,n) not in W];print(K,'base witnesses missing',miss);bad|=bool(miss)
print('F identities',all(F('DET',n)==F('DET',n-10)+6 for n in range(14,10**4,2)),all(F('ERR',n)==F('ERR',n-12)+9 for n in range(16,10**4,2)))
bad|=not(all(F('DET',n)==F('DET',n-10)+6 for n in range(14,10**4,2)) and all(F('ERR',n)==F('ERR',n-12)+9 for n in range(16,10**4,2)))
def union(G1,G2):
    (A1,S1),(A2,S2)=G1,G2;o=len(A1)
    return [set(a) for a in A1]+[{w+o for w in a} for a in A2],S1|{w+o for w in S2}
for K,step,lo in (('DET',10,8),('ERR',12,10)):
    G={n:W[(K,n)] for n in range(lo,lo+step,2)};fails=[]
    for n in range(lo+step,61,2):
        G[n]=union(G[n-step],W[(K,step)]);A,S=G[n]
        if not(len(S)==F(K,n) and KIND[K](n,A,S)):fails.append(n)
    print(K,'disjoint unions checked for',lo+step,'<= n <= 60, failures',fails);bad|=bool(fails)
print('ALL OK' if not bad else 'FAILED');sys.exit(bad)
