# reachable (omega,alpha,chi,size) of induced subgraphs of W_k = C5[W_{k-1}], exact (chi by the weighted C5 formula)
import itertools
def chi5(w):
    if 0 in w:      # blow-up of a disjoint union of paths: perfect
        return max(w[i]+w[(i+1)%5] for i in range(5))
    return max(max(w[i]+w[(i+1)%5] for i in range(5)),(sum(w)+1)//2)
L={(0,0,0,0),(1,1,1,1)}
for k in (1,2):
    N=set()
    # for fixed (omega,alpha) keep all chi and max size
    P={}
    for o,a,c,s in L: P[o,a,c]=max(P.get((o,a,c),0),s)
    I=[k_+(s,) for k_,s in P.items()]
    for t in itertools.product(I,repeat=5):
        o=max(t[i][0]+t[(i+1)%5][0] for i in range(5)); a=max(t[i][1]+t[(i+2)%5][1] for i in range(5))
        N.add((o,a,chi5([x[2] for x in t]),sum(x[3] for x in t)))
    L=N
    print(k,'profiles',len(L),'max chi',max(x[2] for x in L),'chi<=omega^2:',all(x[2]<=x[0]**2 for x in L),'size<=alpha^2*2^k:',all(x[3]<=x[1]**2*2**k for x in L),
      'chi<=omega:',all(x[2]<=x[0] for x in L),'min alpha of sets with size>=chi(W_k):',min(x[1] for x in L if x[3]>=max(y[2] for y in L)))
# brute force check of the chi5 formula by explicit colouring of small blow-ups
def col(adj,n,q):
    c=[-1]*n
    def go(i,u):
        if i==n: return True
        for x in range(min(u+1,q)):
            if all(c[j]!=x for j in adj[i] if j<i):
                c[i]=x
                if go(i+1,max(u,x+1)): return True
        c[i]=-1; return False
    return go(0,0)
ok=True
for w in itertools.product(range(3),repeat=5):
    v=[i for i in range(5) for _ in range(w[i])]; n=len(v); adj=[[j for j in range(n) if j!=i and (v[i]-v[j])%5 in (0,1,4)] for i in range(n)]
    q=0
    while not col(adj,n,q): q+=1
    ok&=(q==chi5(list(w)))
print('C5 blow-up formula, weights 0..2:',ok)
