"""d-regular graphs with codes attaining the bounds  RED 4/(2d+1), DET 18/(6d+7), ERR 15/(5d+3); checked from the definitions.
S consists of layers (copies of Z_g).  Each non-detector is given by its set of detectors: g-orbits of blocks, plus orbits of length g/3 or g/2.
Offsets are chosen greedily; the test is the full definition on the finished graph.   usage: build.py dmax"""
import sys,itertools,json
from collections import defaultdict
KIND={'RED':(2,2),'DET':(2,None),'ERR':(3,3)}
BOUND={'RED':lambda d:(4,2*d+1),'DET':lambda d:(18,6*d+7),'ERR':lambda d:(15,5*d+3)}
def valid(adj,S,kind):
    n=len(adj);k,m=KIND[kind];N=[(set(adj[v])|{v})&S for v in range(n)]
    if min(map(len,N))<k:return False
    cl=[set(adj[v])|{v} for v in range(n)]
    for u in range(n):
        for v in {w for x in cl[u] for w in cl[x]}-{u}:
            a,b=len(N[u]-N[v]),len(N[v]-N[u])
            if (max(a,b)<2) if kind=='DET' else (a+b<m):return False
    return True      # pairs at distance >=3 have disjoint sets of size >=k: a+b>=2k>=m, max(a,b)>=2
def simple_regular(adj,d):return all(len(a)==d==len(set(a)) and v not in a and all(v in adj[w] for w in a) for v,a in enumerate(adj))
def connected(adj):
    s={0};t=[0]
    while t:
        for w in adj[t.pop()]:
            if w not in s:s.add(w);t.append(w)
    return len(s)==len(adj)
def circ(vs,k):
    """k-regular circulant graph on the list vs"""
    n=len(vs);assert n>k and (k%2==0 or n%2==0),(n,k);E=[]
    for j in range(1,k//2+1):E+=[(vs[i],vs[(i+j)%n]) for i in range(n)]
    if k%2:E+=[(vs[i],vs[i+n//2]) for i in range(n//2)]
    return E
def finish(d,ns,ES,sets):
    n=ns+len(sets);E=list(ES);cls=defaultdict(list)
    for i,s in enumerate(sets):E+=[(ns+i,x) for x in s];cls[len(s)].append(ns+i)
    for k,vs in cls.items():E+=circ(vs,d-k) if d>k else []
    adj=[[] for _ in range(n)]
    for a,b in E:adj[a].append(b);adj[b].append(a)
    return adj
def triples(req,g,forb):
    """req: list of needed degrees per layer.  forb[(x,y)] (x<=y): forbidden differences pos(y)-pos(x).  returns list of vertex triples (layer,pos)"""
    req=list(req);out=[];used=defaultdict(set)
    for k,v in forb.items():used[k]|={t%g for t in v}
    def put(x,y,t):
        if x>y:x,y,t=y,x,-t
        used[x,y].add(t%g)
        if x==y:used[x,y].add(-t%g)
    def free(x,y,t):
        if x>y:x,y,t=y,x,-t
        return t%g not in used[x,y] and not (x==y and (t%g==0 or 2*t%g==0))
    for x in sorted(range(len(req)),key=lambda x:-req[x])[:sum(req)%3]:
        assert req[x]>0 and g%3==0;req[x]-=1;out+=[((x,i),(x,i+g//3),(x,i+2*g//3)) for i in range(g//3)];put(x,x,g//3)
    while sum(req):
        L=[]
        for _ in range(3):x=max(range(len(req)),key=lambda x:(req[x],-L.count(x)));req[x]-=1;L.append(x)
        a,b,c=sorted(L);ok=False
        for p in range(g):
            if not free(a,b,p):continue
            for q in range(g):
                D=[(a,b,p),(a,c,q),(b,c,q-p)]
                if all(free(*t) for t in D):
                    norm={(x,y,min(t%g,-t%g) if x==y else t%g) for x,y,t in D}
                    if len(norm)==3:ok=True;break
            if ok:break
        if not ok:return None
        for t in D:put(*t)
        out+=[((a,i),(b,(i+p)%g),(c,(i+q)%g)) for i in range(g)]
    return out
def red(d,h):
    # stars c_i ; L0,L1,L2
    c=lambda i:i%h;L=lambda x,i:(x+1)*h+i%h;ES=[(c(i),L(x,i)) for i in range(h) for x in range(3)];P=[]
    for i in range(h):
        P+=[(c(i),L(0,i+t)) for t in range(1,d-2)]+[(L(1,i),L(2,i+j)) for j in range(d-2)]+[(L(0,i),L(1,i+1)),(L(0,i),L(2,i))]
    return finish(d,4*h,ES,P),4*h
def det(d,g):
    # two copies of c,a,m : index i in Z_{2g} split by parity; layers 0,1 c ; 2,3 a ; 4,5 m
    h=2*g;C=lambda i:i%h;A=lambda i:h+i%h;M=lambda i:2*h+i%h
    lay=lambda x,p:(x//2)*h+(2*(p%g)+x%2)
    ES=[(C(i),A(i)) for i in range(h)]+[(C(i),M(i)) for i in range(h)]+[(C(i),M(i+1)) for i in range(h)]
    P=[(lay(4,i),lay(5,i+2)) for i in range(g)]    # pairs m_{2i} m_{2i+5}
    forb={(0,2):{0},(1,3):{0},(0,4):{0},(1,5):{0},(0,5):{0},(1,4):{1},(0,1):{0,-1},(4,5):{2,0,-1}}
    T=triples([d-3]*2+[d-1]*2+[d-3]*2,g,forb)
    return None if T is None else (finish(d,3*h,ES,P+[tuple(lay(x,p) for x,p in t) for t in T]),3*h)
def err(d,g):
    e=(0,1,3);C=lambda s,i:s*g+i%g;M=lambda t,i:(2+t)*g+i%g
    ES=[(C(0,i),M(t,i)) for i in range(g) for t in range(3)]+[(C(1,i+e[t]),M(t,i)) for i in range(g) for t in range(3)]
    forb=defaultdict(set)
    for t in range(3):forb[0,2+t]|={0};forb[1,2+t]|={-e[t]};forb[0,1]|={e[t]}
    for t in range(3):
        for u in range(t+1,3):forb[2+t,2+u]|={0,e[t]-e[u]}
    T=triples([d-3]*2+[d-2]*3,g,forb)
    return None if T is None else (finish(d,5*g,ES,[tuple(x*g+p for x,p in t) for t in T]),5*g)
if __name__=='__main__':
    bad=0
    for d in range(3,int(sys.argv[1])+1):
        for kind,f,start,step in (('RED',red,max(d+1,8),2),('DET',det,12,12),('ERR',err,12,12)):
            g=start
            while 1:
                r=None
                try:r=f(d,g)
                except AssertionError:pass
                if r:
                    adj,s=r;S=set(range(s))
                    if simple_regular(adj,d) and valid(adj,S,kind):break
                g+=step
                if g>600:r=None;break
            if not r:print(kind,d,'none found');bad+=1;continue
            p,q=BOUND[kind](d);ok=s*q==p*len(adj)
            print(kind,'d',d,'n',len(adj),'|S|',s,'= bound',ok,'connected',connected(adj),'control: one detector removed valid:',valid(adj,S-{0},kind),flush=True);bad+=not ok
    print('failures',bad)
