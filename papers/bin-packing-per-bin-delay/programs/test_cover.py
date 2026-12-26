"""Reduced test of the exact-coverage condition (0) of Lemma 4.
One cell (all items arrive together), only large items (size > delta), exact fractions.
Classes = groups 2,3,..; types = multisets of classes with rounded total <= 1."""
import random, math, sys, json, itertools
from fractions import Fraction as Fr
random.seed(int(sys.argv[1])); NINST=int(sys.argv[2])
st=dict(inst=0, with_cover_all_packed=0, with_cover_cost_le_ref=0, without_cover_zero_vector_unpacked=0, instances_with_unpacked=0, retained_total=0)
def solve(classes, demand, size, h):
    """min number of bins (types) covering demand exactly; DFS over bins as multisets; returns None if impossible"""
    best=[None]
    k=len(classes)
    def rec(rem, nbins, minclass):
        if all(r==0 for r in rem):
            if best[0] is None or nbins<best[0]: best[0]=nbins
            return
        if best[0] is not None and nbins+1>=best[0]+0 and nbins>=best[0]: return
        # lower bound on bins by volume
        vol=sum(rem[i]*size[i] for i in range(k))
        if best[0] is not None and nbins+math.ceil(vol)>=best[0]: return
        # next bin must contain the lowest-index class with rem>0 (symmetry breaking)
        i0=next(i for i in range(k) if rem[i]>0)
        def fill(i, load, cnt, cur):
            if i==k:
                if cur[i0]>0:
                    rec([rem[j]-cur[j] for j in range(k)], nbins+1, i0)
                return
            for c in range(min(rem[i], int((1-load)/size[i]) if size[i]>0 else 0), -1, -1):
                if i==i0 and c==0: continue
                if cnt+c>h: continue
                cur[i]=c; fill(i+1, load+c*size[i], cnt+c, cur)
            cur[i]=0
        fill(0, Fr(0), 0, [0]*k)
    rec(list(demand),0,0)
    return best[0]
for _ in range(NINST):
    delta=Fr(1,4); h=4
    n=random.randint(4,14)
    sizes=sorted([Fr(random.randint(5,16),16) for _ in range(n)], reverse=True)
    # reference packing: random first-fit
    order=list(range(n)); random.shuffle(order); bins=[]
    for i in order:
        c=[b for b in bins if sum(sizes[j] for j in b)+sizes[i]<=1]
        (random.choice(c).append(i) if c and random.random()<.8 else bins.append([i]))
    g=math.ceil(delta*delta*n)  # = 1 for n<=16
    groups=[sizes[k:k+g] for k in range(0,n,g)]
    cls=groups[1:]                      # first group set aside
    rsize=[grp[0] for grp in cls]       # rounded size = largest of the group
    demand=[len(grp) for grp in cls]
    st['inst']+=1; st['retained_total']+=sum(demand)
    if not cls: st['with_cover_all_packed']+=1; st['with_cover_cost_le_ref']+=1; continue
    m=solve(cls, demand, rsize, h)
    if m is not None: st['with_cover_all_packed']+=1
    if m is not None and m<=len(bins): st['with_cover_cost_le_ref']+=1
    st['without_cover_zero_vector_unpacked']+=sum(demand); st['instances_with_unpacked']+=1
# the referee's example at t=10: 1012 unit items, delta=1/4040
N=1012; delta=Fr(1,4040); g=math.ceil(delta*delta*N); assert g==1
retained=N-g   # classes 2..N, one unit item each; rounded size 1: only singleton types fit
st['example_unit_items']=dict(items=N, retained=retained, min_bins_with_cover=retained, zero_vector_unpacked=retained)
print(json.dumps(st))
