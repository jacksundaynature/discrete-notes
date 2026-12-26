# Exhaustive search for R_{d,n}-acceptable graphs via complements F (binom(n-d,2) edges, max degree <= n-d-2).
# usage: search_d.py d n
import sys,random,itertools
from math import comb
d,n=int(sys.argv[1]),int(sys.argv[2]);P=(1<<61)-1;random.seed(1)
m=comb(n-d,2);D=n-d-2;ALL=list(itertools.combinations(range(n),2))
def canon(E):
    A=[set() for _ in range(n)]
    for a,b in E:A[a].add(b);A[b].add(a)
    def refine(c):
        while True:
            s=[(c[v],tuple(sorted(c[u] for u in A[v]))) for v in range(n)];r={x:i for i,x in enumerate(sorted(set(s)))};e=[r[x] for x in s]
            if len(r)==len(set(c)):return e
            c=e
    best=None;st=[refine([0]*n)]
    while st:
        c=st.pop();cnt={}
        for v in range(n):cnt.setdefault(c[v],[]).append(v)
        t=[k for k in sorted(cnt) if len(cnt[k])>1]
        if not t:
            z=tuple(sorted(tuple(sorted((c[a],c[b]))) for a,b in E))
            if best is None or z<best:best=z
            continue
        cell=cnt[t[0]]
        # twins (same neighbourhood) are interchangeable: branch once per neighbourhood
        seen=set()
        for v in cell:
            k=frozenset(A[v])
            if k in seen:continue
            seen.add(k);e=[2*x for x in c];e[v]-=1;st.append(refine(e))
    return best
pos=[[random.randrange(P) for _ in range(d)] for _ in range(n)]
def rank(edges):
    piv={}
    for a,b in edges:
        r={}
        for i in range(d):
            x=(pos[a][i]-pos[b][i])%P;r[a*d+i]=x;r[b*d+i]=(-x)%P
        while r:
            c=min(r)
            if c not in piv:
                iv=pow(r[c],P-2,P);piv[c]={k:v*iv%P for k,v in r.items()};break
            f=r[c]
            for k,v in piv[c].items():
                y=(r.get(k,0)-f*v)%P
                if y:r[k]=y
                else:r.pop(k,None)
    return len(piv)
R=d*n-comb(d+1,2);assert comb(n,2)-m==R
if __name__=='__main__':
    L={()}
    for i in range(m):
        N=set()
        for E in L:
            deg=[0]*n
            for a,b in E:deg[a]+=1;deg[b]+=1
            s=set(E)
            for f in ALL:
                if f not in s and deg[f[0]]<D and deg[f[1]]<D:N.add(canon(E+(f,)))
        L=N
    print('d',d,'n',n,'complements',len(L));cr=0;good=[]
    for F in sorted(L):
        G=[e for e in ALL if e not in set(F)]
        if rank(G)<R:continue
        # E+f is a circuit for all f  <=>  every G+f-g is a basis
        if any(rank([x for x in G if x!=g]+[f])<R for f in F for g in G):continue
        cr+=1
        if any(canon(tuple(x for x in F if x!=f)+(e,))==F for f in F for e in G):continue
        good.append(F)
    print('basis+circuits',cr,'acceptable',len(good))
    noleaf=0
    for F in good:
        deg=[sum(v in e for e in F) for v in range(n)];ok=1 not in deg;noleaf+=ok
        if noleaf<=3 and ok or len(good)<6:print('complement',F,'degrees of G',[n-1-x for x in deg],'no vertex of degree n-2:',ok)
    print('coneable',noleaf)
