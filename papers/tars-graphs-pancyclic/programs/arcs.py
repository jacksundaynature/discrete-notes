# Verify the construction of Section 3: families of cyclic intervals on points 0..m-1,
# swaps only between i and i+1 (not between m-1 and 0).
import sys, functools
from lemma import cycle as icycle, faces as ifaces, adjacent
def mask(s,l,m): return sum(1<<((s+i)%m) for i in range(l))
def faces(m,M): return [F for F in range(1<<m) if all(F&b!=b for b in M)]
def brute(m,M,k):
    V=faces(m,M); nb={a:[b for b in V if adjacent(a,b)] for a in V}
    path=[0,1]; used={0,1}
    def go():
        if len(path)==k: return adjacent(path[-1],0)
        for b in nb[path[-1]]:
            if b not in used:
                used.add(b); path.append(b)
                if go(): return True
                used.discard(b); path.pop()
        return False
    return tuple(path) if go() else None
def rev_from_empty(c): return (0,)+tuple(reversed(c[1:]))
@functools.lru_cache(None)
def cyc(m,M,k):
    "cycle of length k listed as (empty, {0}, ...)"
    if k==3: return (0,1,2)
    if m<=5: return brute(m,M,k)          # base case: exhaustive search
    # D: sets without point 0, an interval instance on points 1..m-1
    I=frozenset((( b&-b).bit_length()-2, b.bit_length()-2) for b in M if not b&1)
    assert all(sum(1<<i for i in range(s+1,e+2)) in M for s,e in I)
    # L: sets F with F+{0} a face; points forced out by two-element members containing 0
    lo=2 if 3 in M else 1
    hi=m-2 if (1|1<<(m-1)) in M else m-1
    keep=sum(1<<i for i in range(lo,hi+1))
    ML=frozenset((b&~1)>>lo for b in M if (b&~1)&keep==(b&~1))
    ml=hi-lo+1
    nd=len(ifaces(0,m-1,I)); nl=len(faces(ml,ML))
    A=[3]+list(range(5,nd+1)); B=[2,3]+list(range(5,nl+1))
    if k==nd+nl: pairs=[(nd,nl)]
    else: pairs=[(a,k-a) for a in A if k-a in B]
    if not pairs: return None
    a,r=pairs[0]
    Z=icycle(0,m-1,I,a)                    # (empty, {first}, ..., {second}) in D
    Z=tuple(x<<1 for x in Z)
    PD=Z if lo==2 else rev_from_empty(Z)   # path empty -> {lo}
    if r==2: Q=(0,1<<lo)
    else:
        c=cyc(ml,ML,r); Q=tuple(x<<lo for x in rev_from_empty(c))   # path empty -> {lo}
    path=PD+tuple(q|1 for q in reversed(Q))  # ends at {0}
    return rev_from_empty(path)
def families(m):
    "all families of cyclic intervals of size >= 2 with no containment"
    arcs=sorted({mask(s,l,m) for l in range(2,m+1) for s in range(m)})
    out=[]
    def ext(i,cur):
        out.append(frozenset(cur))
        for j in range(i,len(arcs)):
            a=arcs[j]
            if all(a&b!=a and a&b!=b for b in cur): ext(j+1,cur+[a])
    ext(0,[])
    return out
def check(c,m,M,k):
    V=set(faces(m,M))
    assert c is not None,('none',m,sorted(M),k)
    assert len(c)==k and len(set(c))==k and set(c)<=V,('vertices',m,sorted(M),k)
    assert c[0]==0 and c[1]==1,('ends',m,sorted(M),k)
    assert all(adjacent(c[i],c[(i+1)%k]) for i in range(k)),('edges',m,sorted(M),k)
if __name__=='__main__':
    for m in range(2,int(sys.argv[1])+1):
        nf=nc=0
        for M in families(m):
            N=len(faces(m,M)); nf+=1
            for k in [3]+list(range(5,N+1))+([4] if N==4 else []):
                if k>N: continue
                check(cyc(m,M,k),m,M,k); nc+=1
        print('m',m,'families',nf,'cycles checked',nc,flush=True)
