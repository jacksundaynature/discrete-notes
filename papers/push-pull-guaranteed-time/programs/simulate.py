"""Simulated 1-1/n quantile of the spreading time on one graph of Theorem 1.3 (n odd), from the hub and from one other vertex.  Floating point; not part of the proofs."""
import random,math,heapq
random.seed(3)
for N,R in((100,40000),(400,40000)):
    D=math.ceil(math.log(N));nb=[set() for _ in range(N+1)]
    for _ in range(D):
        p=list(range(N));random.shuffle(p)
        for i in range(0,N,2):nb[p[i]].add(p[i+1]);nb[p[i+1]].add(p[i])
    for v in range(N):nb[v].add(N);nb[N].add(v)
    n=N+1;w=[1/len(x) for x in nb];L=math.log(n);adj=[list(x) for x in nb]
    for name,s in(('hub',N),('other',0)):
        X=[]
        for _ in range(R):
            S=bytearray(n);q=[(0.,s)];k=0
            while k<n:
                t,u=heapq.heappop(q)
                if S[u]:continue
                S[u]=1;k+=1
                for v in adj[u]:
                    if not S[v]:heapq.heappush(q,(t+random.expovariate(w[u]+w[v]),v))
            X.append(t)
        X.sort();j=int(R*(1-1/n));e=math.sqrt(R/n);print(f'n {n} D {D} start {name:5s} runs {R} mean {sum(X)/R:.3f}  quantile {X[j]:.3f} (one s.e. {X[int(j-e)]:.3f} to {X[min(R-1,int(j+e))]:.3f})  log n {L:.3f}  1.5 log n {1.5*L:.3f}  2 log n {2*L:.3f}',flush=True)
