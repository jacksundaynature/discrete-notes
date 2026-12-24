"""Counterexamples to Conjecture 1 of Jean-Seo (cubic graphs: DET:IC >= 3/4) built from the extremal structure, checked from the definition; ILP optimum for comparison.
Structure: a cubic simple graph H on k vertices (non-detectors), each edge subdivided by a detector u, each u gets a pendant detector w; p adjacent pairs of
non-detectors x-y with four detector neighbours x1,x2,y1,y2; the free edge ends (2 per w, 2 per x1..y2) are joined to each other."""
import itertools,random,sys,numpy as np
from scipy.optimize import milp,LinearConstraint,Bounds
def is_detic(adj,S):
    n=len(adj);N=[set(adj[v])|{v} for v in range(n)]
    if any(len(N[v]&S)<2 for v in range(n)):return False
    return all(len((N[u]-N[v])&S)>=2 or len((N[v]-N[u])&S)>=2 for u,v in itertools.combinations(range(n),2))
def simple_cubic(adj):return all(len(adj[v])==3==len(set(adj[v])) and v not in adj[v] and all(v in adj[w] for w in adj[v]) for v in range(len(adj)))
def connected(adj):
    s={0};st=[0]
    while st:
        for w in adj[st.pop()]:
            if w not in s:s.add(w);st.append(w)
    return len(s)==len(adj)
def optimum(adj,tl=300):
    n=len(adj);N=[set(adj[v])|{v} for v in range(n)];rows=[];lo=[];nv=n
    P=[(u,v) for u in range(n) for v in range(u+1,n) if N[u]&N[v]]
    for v in range(n):rows.append({w:1 for w in N[v]});lo.append(2)
    for u,v in P:
        z=nv;nv+=1
        r={w:1 for w in N[u]-N[v]};r[z]=-2;rows.append(r);lo.append(0)
        r={w:1 for w in N[v]-N[u]};r[z]=2;rows.append(r);lo.append(2)
    A=np.zeros((len(rows),nv))
    for i,r in enumerate(rows):
        for j,c in r.items():A[i,j]=c
    c=np.zeros(nv);c[:n]=1;z=milp(c,constraints=LinearConstraint(A,lo,np.inf),integrality=np.ones(nv),bounds=Bounds(0,1),options=dict(time_limit=tl))
    return (z.status,None if z.x is None else {v for v in range(n) if z.x[v]>.5})
def build(H,k,p,rng):
    """H: list of edges.  returns adjacency, detector set or None"""
    n=0;E=[];U=set(range(k));n=k;free=[]
    for a,b in H:
        u,w=n,n+1;n+=2;E+=[(a,u),(b,u),(u,w)];free+=[w,w]
    for _ in range(p):
        x,y,x1,x2,y1,y2=range(n,n+6);n+=6;U|={x,y};E+=[(x,y),(x,x1),(x,x2),(y,y1),(y,y2)];free+=[x1,x1,x2,x2,y1,y1,y2,y2]
    N1={v for v in free if v>=k+2*len(H)}
    for _ in range(200000):
        rng.shuffle(free);F=[tuple(sorted(free[i:i+2])) for i in range(0,len(free),2)]
        if len(set(F))<len(F) or any(a==b or (a in N1 and b in N1) for a,b in F):continue
        adj=[[] for _ in range(n)]
        for a,b in E+F:adj[a].append(b);adj[b].append(a)
        S=set(range(n))-U
        if simple_cubic(adj) and connected(adj) and is_detic(adj,S):return adj,S
    return None
if __name__=='__main__':
    rng=random.Random(1);K4=list(itertools.combinations(range(4),2));cube=[(a,b) for a in range(8) for b in range(a+1,8) if bin(a^b).count('1')==1]
    r=build(K4,4,1,rng)
    if r:
        adj,S=r;print('n',len(adj),'detectors',len(S),'density',len(S)/len(adj));print('adjacency',adj);print('non-detectors',sorted(set(range(len(adj)))-S));s,o=optimum(adj);print('ILP optimum',s,len(o),is_detic(adj,o))
        bad=set(S);bad.discard(max(S));print('control, one detector removed:',is_detic(adj,bad))
    r=None
    for sd in range(20):
        rng=random.Random(sd)
        # bipartite join of the 24 free ends of the w's with the 24 of three pairs
        k=8;n=k;E=[];W=[];U=set(range(k))
        for a,b in cube:
            u,w=n,n+1;n+=2;E+=[(a,u),(b,u),(u,w)];W+=[w,w]
        T=[]
        for _ in range(3):
            x,y,x1,x2,y1,y2=range(n,n+6);n+=6;U|={x,y};E+=[(x,y),(x,x1),(x,x2),(y,y1),(y,y2)];T+=[x1,x1,x2,x2,y1,y1,y2,y2]
        for _ in range(20000):
            rng.shuffle(T);F=list(zip(W,T))
            if len(set(F))<len(F):continue
            adj=[[] for _ in range(n)]
            for a,b in E+F:adj[a].append(b);adj[b].append(a)
            S=set(range(n))-U
            if simple_cubic(adj) and connected(adj) and is_detic(adj,S):r=(adj,S);break
        if r:break
    adj,S=r;print('n',len(adj),'detectors',len(S),'density',len(S)/len(adj));print('adjacency',adj);print('non-detectors',sorted(set(range(len(adj)))-S));s,o=optimum(adj);print('ILP optimum',s,o and len(o))
