"""attack on the bound |S| >= 18n/25 for cubic graphs: structural facts tested on random DET:ICs (random greedy minimal ones and ILP optima) of random cubic graphs."""
import random,sys,re,ast
from cubic import is_detic,optimum,simple_cubic
def rc(n,rng):
    while 1:
        p=[v for v in range(n) for _ in range(3)];rng.shuffle(p);adj=[[] for _ in range(n)];ok=True
        for i in range(0,3*n,2):
            a,b=p[i],p[i+1]
            if a==b or b in adj[a]:ok=False;break
            adj[a].append(b);adj[b].append(a)
        if ok and is_detic(adj,set(range(n))):return adj
def facts(adj,S):
    n=len(adj);U=set(range(n))-S;c={v:sum(w in U for w in adj[v]) for v in range(n)}
    S0,S1,S2=[{v for v in S if c[v]==i} for i in range(3)];U1={v for v in U if c[v]==0};U2={v for v in U if c[v]==1}
    f=[all(c[v]<=2 for v in S) and all(c[v]<=1 for v in U),
       all(w in U or w in S0 for v in S1|S2 for w in adj[v]),
       all(sum(w in S2 for w in adj[v])<=1 for v in S0),
       all(w in U2 or w in S1 for v in U2 for w in adj[v]),
       len(S1)+2*len(S2)==3*len(U1)+2*len(U2),len(S0)>=len(S2),3*len(S0)>=2*len(S1)+len(S2),len(S1)>=2*len(U2),7*len(S)>=18*len(U)]
    return f
def intbound(n):
    """least |S| allowed by the counting relations alone"""
    best=n
    for U2 in range(0,n+1,2):
        for U1 in range(0,n-U2+1):
            for S2 in range(0,(3*U1)//2+1):
                S1=3*U1+2*U2-2*S2
                if S1<2*U2:continue
                if U1+U2+S1+S2+max(S2,-(-(2*S1+S2)//3))<=n:best=min(best,n-U1-U2)
    return best
if __name__=='__main__':
    print('integer bound from the relations:',{n:(intbound(n),-(-3*n//4)) for n in range(8,52,2)})
    rng=random.Random(5);bad=0;cnt=0;tight={}
    for t in range(1500):
        n=rng.choice(range(10,42,2));adj=rc(n,rng);S=set(range(n));o=list(S);rng.shuffle(o)
        for v in o:
            if is_detic(adj,S-{v}):S.discard(v)
        cnt+=1;bad+=not all(facts(adj,S))
    print('random minimal DET:ICs',cnt,'violations of a fact',bad)
    m=0
    for t in range(150):
        n=rng.choice(range(10,32,2));adj=rc(n,rng);s,S=optimum(adj,60)
        if s!=0:continue
        m+=1;assert all(facts(adj,S)) and len(S)>=intbound(n);tight.setdefault(n,[]).append(len(S))
    print('ILP optima',m,{n:(min(v),intbound(n)) for n,v in sorted(tight.items())})
    t=open('logs/cubic.log').read()
    for a,b in zip(re.findall(r'^adjacency (.*)$',t,re.M),re.findall(r'^non-detectors (.*)$',t,re.M)):
        adj=ast.literal_eval(a);S=set(range(len(adj)))-set(ast.literal_eval(b));print('extremal example n',len(adj),facts(adj,S))
        # cyclic covers: voltage 1 on one edge
        n=len(adj);x,y=max((v,w) for v in range(n) for w in adj[v])
        for m in (2,3):
            A=[[0]*0 for _ in range(n*m)]
            for i in range(m):
                for v in range(n):
                    for w in adj[v]:
                        s=1 if (v,w)==(x,y) else -1 if (v,w)==(y,x) else 0;A[v+n*i].append(w+n*((i+s)%m))
            T={v+n*i for v in S for i in range(m)};seen={0};st=[0]
            while st:
                for w in A[st.pop()]:
                    if w not in seen:seen.add(w);st.append(w)
            print('   cover',m,'n',n*m,'simple cubic',simple_cubic(A),'connected',len(seen)==n*m,'DET:IC',is_detic(A,T),len(T))
    # control: sets that are not DET:ICs should break facts
    k=0
    for t in range(300):
        n=20;adj=rc(n,rng);S=set(rng.sample(range(n),15));k+=not all(facts(adj,S)[:4]) 
    print('control: random 15-subsets of 20 vertices breaking a structural fact',k,'of 300')
