"""Exact membership test for L^k (graphs of k-local words), written from the definition.
By the source's Lemma 3 we may assume every letter occurs at most k+1 times.
A state is the tuple of marked blocks (<= k); the next marked letter is inserted
into blocks or gaps, adjacent blocks may be declared adjacent (merged)."""
import itertools,sys

def alternates(word,a,b):
    prev=None
    for c in word:
        if c==a or c==b:
            if c==prev: return False
            prev=c
    return True

def merges(blocks):
    n=len(blocks)
    for mask in range(1<<max(n-1,0)):
        out=[blocks[0]]
        for i in range(1,n):
            if mask>>(i-1)&1: out[-1]+=blocks[i]
            else: out.append(blocks[i])
        yield tuple(out)

def insert(blocks,x,copies,k):
    """All ways to put `copies` new copies of x into the gaps around the blocks.
    Nothing may go inside a block (the block would not have been contiguous).
    Each used gap becomes a block; merges() then covers attaching to neighbours."""
    for ch in itertools.combinations_with_replacement(range(len(blocks)+1),copies):
        out=[]
        for i in range(len(blocks)+1):
            c=ch.count(i)
            if c: out.append((x,)*c)
            if i<len(blocks): out.append(blocks[i])
        yield out

def member(n,adj,k,witness=False):
    failed=set()
    def rec(blocks,marked,order):
        if len(marked)==n:
            return (sum(blocks,()),order)
        key=(blocks,marked)
        if key in failed: return None
        for x in range(n):
            if x in marked: continue
            for copies in range(1,k+2):
                for out in insert(blocks,x,copies,k):
                    flat=sum(out,())
                    if any(alternates(flat,x,y)!=((x,y) in adj) for y in marked): continue
                    for m in merges(out):
                        if len(m)>k: continue
                        r=rec(m,marked|{x},order+(x,))
                        if r: return r
        failed.add(key)
        return None
    r=rec((),frozenset(),())
    if r and witness:
        check(n,adj,k,*r)
    return r

def check(n,adj,k,word,order):
    """independent check of a witness against Definitions 1 and 4"""
    for a in range(n):
        for b in range(a+1,n):
            assert alternates(word,a,b)==((a,b) in adj),(a,b,word)
    m=set()
    for x in order:
        m.add(x)
        blocks=sum(1 for i,c in enumerate(word) if c in m and (i==0 or word[i-1] not in m))
        assert blocks<=k,(word,order)
    assert sorted(order)==list(range(n)) and set(word)==set(range(n))

def graph(n,edges):
    return n,frozenset(e for a,b in edges for e in ((a,b),(b,a)))
def path(n): return graph(n,[(i,i+1) for i in range(n-1)])
def cycle(n): return graph(n,[(i,(i+1)%n) for i in range(n)])
def cone(g):
    n,a=g; return graph(n+1,list(a)+[(i,n) for i in range(n)])
def union(g,h):
    n,a=g; m,b=h; return graph(n+m,list(a)+[(x+n,y+n) for x,y in b])
def co(g):
    n,a=g; return graph(n,[(x,y) for x in range(n) for y in range(x+1,n) if (x,y) not in a])
