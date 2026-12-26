# symmetric AFG, h=n+1, u=h*d-(k-1). random coins + repair; compare with the exact optimum on small graphs.
import random,math,itertools,sys
def repair(n,adj,x):
    x=list(x); hap=[any(x[w]==x[v] for w in adj[v]) for v in range(n)]
    dist=[0 if hap[v] else None for v in range(n)]; y=x[:]
    def bfs(q):
        while q:
            nq=[]
            for v in q:
                for w in adj[v]:
                    if dist[w] is None: dist[w]=dist[v]+1; nq.append(w)
            q=nq
    bfs([v for v in range(n) if hap[v]])
    for v in range(n):
        if dist[v] is None:      # component without a happy vertex: root it at v
            dist[v]=0; bfs([v])
            # v itself needs a friend: its neighbours have distance 1 and move to it
    for v in range(n):
        if dist[v]%2: y[v]=1-x[v]
    return y,hap
def util(n,adj,part): # part: label list
    size={}; 
    for l in part: size[l]=size.get(l,0)+1
    return [(n+1)*sum(part[w]==part[v] for w in adj[v])-(size[part[v]]-1) for v in range(n)]
def parts(n):
    def rec(i,m,p):
        if i==n: yield p; return
        for l in range(m+1): p[i]=l; yield from rec(i+1,max(m,l+1),p)
    yield from rec(0,0,[0]*n)
if __name__=='__main__':
    random.seed(1); worst=0; tests=0
    for it in range(20000):
        n=random.randrange(2,40); p=random.choice([.03,.06,.1,.2,.5]); adj=[set() for _ in range(n)]
        for v in range(1,n):
            if random.random()<.7: w=random.randrange(v) if random.random()<.5 else 0; adj[v].add(w); adj[w].add(v)
        for a,b in itertools.combinations(range(n),2):
            if random.random()<p: adj[a].add(b); adj[b].add(a)
        for v in range(n):
            if not adj[v]: w=(v+1)%n; adj[v].add(w); adj[w].add(v)
        x=[random.randrange(2) for _ in range(n)]; y,hap=repair(n,adj,x); tests+=1
        for v in range(n):
            f=sum(y[w]==y[v] for w in adj[v]); b=sum(x[w]==x[v] for w in adj[v])
            assert f>=max(1,b),(n,adj,x,y,v)
            assert not hap[v] or y[v]==x[v]
    print('repair claims hold in',tests,'random graphs')
    for n in range(2,8):
        w=0
        for it in range(60 if n<7 else 25):
            while True:
                adj=[set() for _ in range(n)]
                p=random.random()
                for a,b in itertools.combinations(range(n),2):
                    if random.random()<p: adj[a].add(b); adj[b].add(a)
                if all(adj): break
            f=lambda q:(lambda u: math.exp(sum(map(math.log,u))/n) if min(u)>0 else 0)(util(n,adj,q))
            opt=max(f(q) for q in parts(n)); best=max([f([0]*n)]+[f(repair(n,adj,x)[0]) for x in itertools.product((0,1),repeat=n)]); w=max(w,opt/best)
        print('n',n,'largest ratio optimum / best repaired bipartition or grand coalition',round(w,4))
