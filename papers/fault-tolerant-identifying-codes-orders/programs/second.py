"""second, independent proof of the non-existence results.  Uses the slack identities (Lemma 4) to list the possible graphs H, and a search in another order.
 RED: components of H have 4e-3t <= delta;  DET, ERR: H = high detectors (degree >=3) + leaves (DET) + middle vertices joined to two high ones.
for the cases of data/minima.json with n>10.  slow (about 22 minutes, nearly all of it for DET d=5 n=18)."""
import sys,itertools,time,json,os
pc=lambda x:bin(x).count('1')
P={'RED':(lambda d:4,lambda d:2*d+1),'DET':(lambda d:18,lambda d:6*d+7),'ERR':(lambda d:15,lambda d:5*d+3)}
def good(k,a,b):
    p,q=pc(a&~b),pc(b&~a);return max(p,q)>=2 if k=='DET' else p+q>=(3 if k=='ERR' else 2)
def closed(s,E):
    N=[1<<v for v in range(s)]
    for u,v in E:N[u]|=1<<v;N[v]|=1<<u
    return N
def okH(k,d,N):
    lo=3 if k=='ERR' else 2;return all(lo<=pc(a)<=d+1 for a in N) and all(good(k,a,b) for a,b in itertools.combinations(N,2))
def connected_graphs(t,emax,memo={}):
    """connected graphs on t vertices with at most emax edges, up to isomorphism (canonical form: minimum over all permutations respecting degrees)"""
    if t==1:return [()] if emax>=0 else []
    if (t,emax) in memo:return memo[t,emax]
    seen={}
    for m in range(t-1,emax+1):
        for G in connected_graphs(t-1,m-1):          # every connected graph has a vertex whose removal leaves it connected
            r=m-len(G)
            if 1<=r<=t-1:
                for T in itertools.combinations(range(t-1),r):
                    E=G+tuple((x,t-1) for x in T);seen[canon(t,E)]=1
    memo[t,emax]=list(seen);return memo[t,emax]
def canon(t,E):
    A=[set() for _ in range(t)]
    for u,v in E:A[u].add(v);A[v].add(u)
    c=[len(a) for a in A]
    for _ in range(3):
        key=[(c[v],tuple(sorted(c[w] for w in A[v]))) for v in range(t)];o=sorted(set(key));c=[o.index(x) for x in key]
    cl=[[v for v in range(t) if c[v]==i] for i in range(max(c)+1)];best=None
    for pr in itertools.product(*[itertools.permutations(x) for x in cl]):
        pos={v:i for i,v in enumerate(itertools.chain(*pr))};f=tuple(sorted(tuple(sorted((pos[u],pos[v]))) for u,v in E))
        if best is None or f<best:best=f
    return best
def H_red(d,s,delta):
    out=[]
    def rec(left,tmax,bud,parts):
        if left==0:out.append(parts);return
        for t in range(min(left,tmax),3,-1):
            for G in connected_graphs(t,(3*t+bud)//4):
                key=(t,G)
                if parts and key>parts[-1]:continue
                rec(left-t,t,bud-(4*len(G)-3*t),parts+[key])
    rec(s,s,delta,[])
    for parts in out:
        E=[];o=0
        for t,G in parts:E+=[(u+o,v+o) for u,v in G];o+=t
        yield E
def H_hl(k,d,s,delta):
    seen=set()
    for h in range(1,s+1):
        prs=list(itertools.combinations(range(h),2))
        for a in range(0,(h if k=='DET' else 0)+1):
            b=s-h-a
            if b<0 or b>len(prs):continue
            for e in range(0,min(delta//2,len(prs))+1):
                K=a+2*b+2*e;kap=K-3*h
                if kap<0:continue
                sl=(3*(s%2)+5*kap+(h-a)+2*e) if k=='DET' else 4*kap+2*e
                if sl>delta:continue
                for B in itertools.combinations(prs,b):
                    for D in itertools.combinations(prs,e):
                        dg=[0]*h
                        for u,v in B+D:dg[u]+=1;dg[v]+=1
                        if max(dg)>d or sum(x<3 for x in dg)>a or min(dg)<2:continue
                        for L in itertools.combinations(range(h),a):
                            if any(dg[v]+(v in L)<3 or dg[v]+(v in L)>d for v in range(h)):continue
                            f=None
                            col=[(dg[v],v in L) for v in range(h)];o=sorted(range(h),key=lambda v:col[v]);cls=[list(g) for _,g in itertools.groupby(o,key=lambda v:col[v])]
                            for pr in itertools.product(*[itertools.permutations(x) for x in cls]):
                                q={v:i for i,v in enumerate(itertools.chain(*pr))}
                                g=(tuple(sorted(tuple(sorted((q[u],q[v]))) for u,v in B)),tuple(sorted(tuple(sorted((q[u],q[v]))) for u,v in D)),tuple(sorted(q[v] for v in L)))
                                if f is None or g<f:f=g
                            if (h,f) in seen:continue
                            seen.add((h,f));E=list(D);x=h
                            for u,v in B:E+=[(u,x),(v,x)];x+=1
                            for v in L:E.append((v,x));x+=1
                            yield E
def graphical(x):
    x=sorted(x,reverse=True)
    while x and x[0]>0:                      # Havel-Hakimi
        k=x.pop(0)
        if k>len(x):return False
        for i in range(k):
            x[i]-=1
            if x[i]<0:return False
        x.sort(reverse=True)
    return True
def search(k,d,n,s):
    p,q=P[k][0](d),P[k][1](d);delta=q*s-p*n;nh=na=0;cnt=[0]
    if delta<0:return False,0,0,0
    base=2 if k=='RED' else 3
    for E in (H_red(d,s,delta) if k=='RED' else H_hl(k,d,s,delta)):
        nh+=1;N=closed(s,E)
        if not okH(k,d,N):continue
        na+=1;need=[d+1-pc(a) for a in N];leafs=sum(pc(a)==2 for a in N)
        C=[a for a in range(1,1<<s) if (3 if k=='ERR' else 2)<=pc(a)<=d and all(good(k,a,b) for b in N) and all(need[u] for u in range(s) if a>>u&1)]
        C.sort(key=lambda a:(-pc(a),a))
        # families in a fixed order of the sets (large sets first): decide set by set, with counting bounds
        def rec(cand,need,m,R,ch):
            cnt[0]+=1
            if m==0:return R==0 and graphical([d-pc(a) for a in ch])
            if len(cand)<m or R<(3 if k=='ERR' else 2)*m:return False
            cov=[0]*s
            for a in cand:
                for u in range(s):cov[u]+=a>>u&1
            u=None
            for v in range(s):
                if cov[v]<need[v]:return False
                if need[v] and (u is None or cov[v]-need[v]<cov[u]-need[u]):u=v
            if u is None:return False
            a=next(x for x in cand if x>>u&1)
            # branch 1: a is chosen
            nd=[need[v]-(a>>v&1) for v in range(s)]
            c2=[x for x in cand if x!=a and good(k,a,x) and all(nd[v] or not x>>v&1 for v in range(s))]
            if rec(c2,nd,m-1,R-pc(a),ch+[a]):return True
            # branch 2: a is not chosen
            return rec([x for x in cand if x!=a],need,m,R,ch)
        if rec(C,need,n-s,sum(need),[]):return True,nh,na,cnt[0]
    return False,nh,na,cnt[0]
if __name__=='__main__':
    sys.setrecursionlimit(10000);bad=0
    tests=[('RED',3,10,6),('RED',3,14,8),('DET',3,14,11),('DET',3,12,9),('ERR',3,12,10),('RED',4,11,5),('RED',4,13,6),('DET',4,11,7),('DET',4,12,8),('ERR',4,10,7),('ERR',4,11,8),('RED',5,14,6),('ERR',5,12,7)]
    for t in tests:r=search(*t);bad+=not r[0]
    print('control: codes that exist are found',len(tests)-bad,'of',len(tests),flush=True)
    for x in json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','data','minima.json'))):
        k,d,n,m=x['kind'],x['d'],x['n'],x['minimum']
        if n<=10:continue                 # these are settled by brute.cpp
        s=m-1 if m else n;t=time.time();r=search(k,d,n,s);bad+=r[0]
        print(k,'d',d,'n',n,'s',s,'EXISTS' if r[0] else 'NONE','| slack',P[k][1](d)*s-P[k][0](d)*n,'graphs H',r[1],'admissible',r[2],'nodes',r[3],'%.1f s'%(time.time()-t),flush=True)
    print('problems',bad);sys.exit(bad>0)
