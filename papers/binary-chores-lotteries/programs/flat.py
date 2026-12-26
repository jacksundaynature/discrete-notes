"""flat(ts,r,n): is there an allocation with every own cost 1 and every bundle costing >=1 to everybody?  Search by chore and holder, written apart from cover.cpp."""
import itertools as I
def flat(ts,r,n):
    """ts = masks of agents who pay 0. holder-by-chore search (not bundle by bundle as in cover.cpp)"""
    bc=lambda x:bin(x).count('1');full=(1<<n)-1;ts=sorted(ts,key=bc);m=len(ts)
    for U in I.combinations(range(n),r):
        us=sum(1<<i for i in U);dead=set()
        def go(k,cost,seen):
            if cost==full and all(s==full for s in seen):return True
            if k==m or n-bc(cost)>m-k or (k,cost,seen) in dead:return False
            t=ts[k]
            for j in range(n):
                if t>>j&1:c2=cost
                elif cost>>j&1:continue
                else:c2=cost|1<<j
                s2=list(seen);s2[j]|=full&~t
                if go(k+1,c2,tuple(s2)):return True
            dead.add((k,cost,seen));return False
        if go(0,us,tuple(full if us>>i&1 else 0 for i in range(n))):return True
    return False
def z(n,ds):return [((1<<n)-1)^d for d in ds]
def reg(n,k):  # own enumeration of k-regular multisets, up to nothing (labelled)
    T=range(1,(1<<n)-1);out=[]
    def go(t,deg,l):
        if t==(1<<n)-1:
            if all(x==k for x in deg):out.append(l)
            return
        q=0
        while True:
            d=[deg[i]+q*(t>>i&1) for i in range(n)]
            if max(d)>k:break
            go(t+1,d,l+[t]*q);q+=1
    go(1,[0]*n,[]);return out
def key(n,l):return min(tuple(sorted(sum(1<<p[i] for i in range(n) if t>>i&1) for t in l)) for p in I.permutations(range(n)))
