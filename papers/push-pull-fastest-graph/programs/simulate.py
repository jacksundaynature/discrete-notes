"""Simulation of the graph of Theorem 1.3: a hub joined to N vertices, and the union of D = ceil(log N) random perfect matchings on them.
For each N one graph is drawn and kept, and the spreading from the hub is repeated on it, so the mean estimates a(G,h) for this graph G.
Floating point; not part of the proofs.  The boundaries of small sets are tested in sets.py."""
import random,math,heapq
random.seed(11)
for N,R in ((100,4000),(1000,600),(10000,60),(100000,8)):
    D=math.ceil(math.log(N));nb=[set() for _ in range(N)]
    for _ in range(D):
        p=list(range(N));random.shuffle(p)
        for i in range(0,N,2):nb[p[i]].add(p[i+1]);nb[p[i+1]].add(p[i])
    d=[len(x)+1 for x in nb];lost=[D-len(x) for x in nb];X=[]
    for _ in range(R):
        T=[random.expovariate(1/N+1/d[v]) for v in range(N)];q=[(T[v],v) for v in range(N)];heapq.heapify(q);S=bytearray(N);last=0
        while q:
            t,u=heapq.heappop(q)
            if S[u]:continue
            S[u]=1;last=t
            for v in nb[u]:
                if not S[v]:
                    y=t+random.expovariate(1/d[u]+1/d[v])
                    if y<T[v]:T[v]=y;heapq.heappush(q,(y,v))
        X.append(last)
    m=sum(X)/R;se=(sum((y-m)**2 for y in X)/(R-1)/R)**.5;n=N+1;L=math.log(n);b=.5*L+.5*math.log(L)
    print('n %7d D %3d one graph, runs %5d mean %.3f +- %.3f   0.5 log n + 0.5 log log n = %.3f   difference %.3f   (n-1)/n H_{n-1} = %.3f   vertices that lost 1, 2, more edges: %d %d %d'%(n,D,R,m,se,b,m-b,(n-1)/n*sum(1/i for i in range(1,n)),lost.count(1),lost.count(2),sum(x>2 for x in lost)),flush=True)
