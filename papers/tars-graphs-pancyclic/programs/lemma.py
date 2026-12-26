# Verify the inductive construction of Lemmas 1 and 2 for every interval family on m <= argv[1] points.
# ground: elements lo..m-1 (a suffix); I: frozenset of (s,e) intervals, lo<=s<e<m. Faces = bitmasks.
import sys, itertools, functools
def faces(lo,m,I):
    bad=[sum(1<<i for i in range(s,e+1)) for s,e in I]
    return [F<<lo for F in range(1<<(m-lo)) if all((F<<lo)&b!=b for b in bad)]
def adjacent(A,B):
    x=A^B
    if bin(x).count('1')==1: return True
    if bin(x).count('1')==2 and bin(A&x).count('1')==1:
        low=x&-x; return x==low*3          # swap of consecutive positions
    return False
def delete(lo,m,I):
    return lo+1, frozenset((s,e) for s,e in I if s>lo)
def link(lo,m,I):
    nlo=lo+1
    if (lo,lo+1) in I: nlo=lo+2
    J=set((max(s,lo+1),e) for s,e in I)          # intervals containing lo lose it
    J={(s,e) for s,e in J if s>=nlo and e>s}
    return nlo, frozenset(J)
def brute(lo,m,I,k):
    # cycle 0, {c1}, ..., {c2} with k vertices
    V=faces(lo,m,I); c1=1<<lo; c2=1<<(lo+1)
    nb={a:[b for b in V if adjacent(a,b)] for a in V}
    path=[0,c1]; used={0,c1}
    def go():
        if len(path)==k: return path[-1]==c2
        for b in nb[path[-1]]:
            if b not in used and (b!=c2 or len(path)==k-1):
                used.add(b); path.append(b)
                if go(): return True
                used.discard(b); path.pop()
        return False
    return list(path) if go() else None
@functools.lru_cache(None)
def cycle(lo,m,I,k):
    "cycle of length k as [empty,{c1},...,{c2}]"
    g=m-lo
    if k==3: return (0,1<<lo,2<<lo)
    if g<=4:
        r=brute(lo,m,I,k); return tuple(r) if r else None   # base case: exhaustive search, ground size <= 4
    dl,dI=delete(lo,m,I); ll,lI=link(lo,m,I)
    nd=len(faces(dl,m,dI)); nl=len(faces(ll,m,lI))
    A=[3]+list(range(5,nd+1)); B=[2,3]+list(range(5,nl+1))
    for a in A:
        r=k-a
        if r in B:
            Z=cycle(dl,m,dI,a)                      # 0,{c2},...,{c3}
            Q=path(ll,m,lI,lo+2,r)                  # 0,...,{c3}
            c1=1<<lo
            return (0,)+tuple(q|c1 for q in Q)+tuple(reversed(Z[1:]))
    return None
def path(lo,m,I,x,r):
    "path with r vertices from empty to {x}, x one of the first two ground elements"
    if r==2: return (0,1<<x)
    Z=cycle(lo,m,I,r)
    if x==lo: return (0,)+tuple(reversed(Z[1:]))
    assert x==lo+1; return Z
def families(m):
    iv=[(s,e) for s in range(m) for e in range(s+1,m)]
    out=[()]
    def ext(cur,smin,emin):
        for s,e in iv:
            if s>=smin and e>emin:
                new=cur+((s,e),); out.append(new); ext(new,s+1,e)
    ext((),0,0)
    return [frozenset(f) for f in out]
def check(c,lo,m,I,k):
    V=set(faces(lo,m,I))
    assert c is not None,('none',m,sorted(I),k)
    assert len(c)==k and len(set(c))==k and set(c)<=V,('vertices',m,sorted(I),k)
    assert c[0]==0 and c[1]==1<<lo and c[-1]==2<<lo,('ends',m,sorted(I),k)
    assert all(adjacent(c[i],c[(i+1)%k]) for i in range(k)),('edges',m,sorted(I),k)
if __name__=='__main__':
    M=int(sys.argv[1])
    for m in range(2,M+1):
        nf=0;nc=0
        for I in families(m):
            N=len(faces(0,m,I)); nf+=1
            for k in [3]+list(range(5,N+1))+([4] if N==4 else []):
                if k>N: continue
                check(cycle(0,m,I,k),0,m,I,k); nc+=1
        print('m',m,'families',nf,'cycles checked',nc,flush=True)
