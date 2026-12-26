# Search 2-connected graphs whose pivot flip graph has no Hamiltonian cycle.
import itertools,random,sys,time
def trees(n,E):
    res=[]
    for S in itertools.combinations(range(len(E)),n-1):
        p=list(range(n))
        for i in S:
            a,b=E[i]
            while p[a]!=a:p[a]=p[p[a]];a=p[a]
            while p[b]!=b:p[b]=p[p[b]];b=p[b]
            if a==b:break
            p[a]=b
        else:res.append(sum(1<<i for i in S))
    return res
def flip(E,T):
    ix={t:i for i,t in enumerate(T)};A=[[] for _ in T]
    adj=[[j for j in range(len(E)) if j!=i and set(E[i])&set(E[j])] for i in range(len(E))]
    for i,t in enumerate(T):
        for e in range(len(E)):
            if t>>e&1:
                for f in adj[e]:
                    if not t>>f&1:
                        j=ix.get(t^(1<<e)^(1<<f))
                        if j is not None:A[i].append(j)
    return A
def posa(A,limit):
    N=len(A);S=[set(a) for a in A]
    for attempt in range(6):
        v=random.randrange(N);path=[v];pos={v:0}
        for step in range(limit):
            end=path[-1]
            free=[u for u in A[end] if u not in pos]
            if free:
                u=min(free,key=lambda x:(sum(y not in pos for y in A[x]),random.random()))
                pos[u]=len(path);path.append(u);continue
            if len(path)==N and path[0] in S[end]:
                assert all(b in S[a] for a,b in zip(path,path[1:]+path[:1])) and len(set(path))==N
                return True
            u=random.choice(A[end]);i=pos[u]
            path[i+1:]=path[:i:-1]
            for k in range(i+1,len(path)):pos[path[k]]=k
            if random.random()<0.02:
                path.reverse()
                for k,x in enumerate(path):pos[x]=k
    return False
def test(n,E,name,cap=1500):
    T=trees(n,E)
    if len(T)<3 or len(T)>cap:return None
    A=flip(E,T)
    r=posa(A,60*len(T)+3000)
    if not r:print('NO CYCLE FOUND',name,n,E,'trees',len(T),'mindeg',min(map(len,A)),flush=True)
    return r
def subdivide(n,E,L):
    out=[];m=n
    for (u,v),l in zip(E,L):
        cur=u
        for k in range(l-1):out.append((cur,m));cur=m;m+=1
        out.append((cur,v))
    return m,out
def two_conn(n,E):
    for x in range(n):
        adj={v:[] for v in range(n) if v!=x}
        for a,b in E:
            if x not in (a,b):adj[a].append(b);adj[b].append(a)
        s=next(iter(adj));seen={s};st=[s]
        while st:
            for u in adj[st.pop()]:
                if u not in seen:seen.add(u);st.append(u)
        if len(seen)!=n-1:return False
    return True
random.seed(int(sys.argv[1]));T0=time.time()
K4=[(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]
K33=[(a,b) for a in (0,1,2) for b in (3,4,5)]
PR=[(0,1),(1,2),(2,0),(3,4),(4,5),(5,3),(0,3),(1,4),(2,5)]
cnt={}
for name,(n,E),lens,trials in [('K4',(4,K4),range(1,5),None),('K33',(6,K33),range(1,3),None),('prism',(6,PR),range(1,3),None)]:
    for L in itertools.product(lens,repeat=len(E)):
        if time.time()-T0>float(sys.argv[2])*0.6:break
        r=test(*subdivide(n,E,L),name+str(L))
        if r is not None:cnt[name,r]=cnt.get((name,r),0)+1
    print(name,cnt,flush=True)
while time.time()-T0<float(sys.argv[2]):
    n=random.randint(5,9);m=random.randint(n+1,n+5)
    P=list(itertools.combinations(range(n),2))
    E=random.sample(P,min(m,len(P)))
    if not two_conn(n,E):continue
    r=test(n,E,'rand')
    if r is not None:cnt['rand',r]=cnt.get(('rand',r),0)+1
print(cnt)
