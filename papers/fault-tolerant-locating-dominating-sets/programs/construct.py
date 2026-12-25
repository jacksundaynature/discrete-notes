"""The construction of the proof: H, round-robin sets, swaps that keep all degrees, residual graph (Havel-Hakimi); then a check from the definitions of Jean and Seo."""
import sys,random
sys.path.insert(0,'programs')
from F import F
def detgraph(k,d,n,s):
    """edges of H on 0..s-1, list of extra pair-traces"""
    match=lambda a:[(i,i+1) for i in range(a,s-1,2)]
    path=lambda a,l:[(a+i,a+i+1) for i in range(l-1)]
    if k=='RED':return (match(0),[]) if s%2==0 else (path(0,3)+match(3),[])
    if k=='DET':
        if s%2:return path(0,5)+match(5),([(0,4)] if d>3 else [])
        if d>3:return match(0),[]
        c=(5*s-3*n)//2;E=[]
        for i in range(c):E+=path(4*i,4)
        return E+match(4*c),[]
    E=[(i,(i+1)%s) for i in range(s)]
    if d==3 and 4*s-3*n==2:E.append((0,s//2))
    return E,[]
def HH(need,off):
    E=[];x=[[v,i] for i,v in enumerate(need)]
    while x:
        x.sort(reverse=True);t=x[0][0]
        if t==0:return E
        if t<0 or t>=len(x) or x[t][0]<=0:return None
        for i in range(1,t+1):x[i][0]-=1;E.append((off+x[0][1],off+x[i][1]))
        x[0][0]=0
    return E
def build(k,d,n,rng):
    s=F(k,d,n);H,P=detgraph(k,d,n,s);nb=[set() for _ in range(s)]
    for a,b in H:nb[a].add(b);nb[b].add(a)
    forb=[set() for _ in range(s)]
    for u in range(s):
        for v in nb[u]:forb[u].add(v);forb[u]|=nb[v]
        forb[u].discard(u)
    g=[d-len(nb[u]) for u in range(s)]
    for a,b in P:g[a]-=1;g[b]-=1;forb[a].add(b);forb[b].add(a)
    N=n-s-len(P);b=2 if k=='RED' else 3;I=sum(g)
    if not (b*N<=I<=(b+1)*N) or max(g)>N:return s,None,'sizes'
    if I>b*N and d==b:return s,None,'too large sets'
    A=[[] for _ in range(N)];i=0
    for u in range(s):
        for _ in range(g[u]):A[i%N].append(u);i+=1
    mult={}
    def add(x,Y,t):
        for y in Y:
            q=(min(x,y),max(x,y));mult[q]=mult.get(q,0)+t
    for a in A:
        for j in range(len(a)):add(a[j],a[:j],1)
    rel=lambda x,y:x==y or y in forb[x] or mult.get((min(x,y),max(x,y)),0)>0
    def bad(a,j):return any(y in forb[a[j]] or mult[(min(a[j],y),max(a[j],y))]>1 for y in a if y!=a[j])
    todo=True;sw=0
    while todo:
        todo=False
        for ia,a in enumerate(A):
            for j in range(len(a)):
                if not bad(a,j):continue
                todo=True;x=a[j];R=a[:j]+a[j+1:]
                for tr in range(200000):
                    ib=rng.randrange(N);jb=rng.randrange(len(A[ib]));z=A[ib][jb];Q=A[ib][:jb]+A[ib][jb+1:]
                    if ib!=ia and not any(rel(z,y) for y in R) and not any(rel(x,y) for y in Q):break
                else:return s,None,'no swap'
                add(x,R,-1);add(z,Q,-1);a[j]=z;A[ib][jb]=x;add(z,R,1);add(x,Q,1);sw+=1
    T=[list(p) for p in P]+A;E=HH([d-len(a) for a in T],s)
    if E is None:return s,None,'residual'
    return s,H+E+[(u,s+i) for i,a in enumerate(T) for u in a],sw
def valid(k,d,n,s,E):
    if len(set(map(frozenset,E)))!=len(E):return False
    N=[set() for _ in range(n)]
    for a,b in E:
        if a==b:return False
        N[a].add(b);N[b].add(a)
    if any(len(x)!=d for x in N):return False
    B=[frozenset(y for y in x if y<s) for x in N];dom=3 if k=='ERR' else 2
    if any(len(B[v])+(v<s)<dom for v in range(n)):return False
    for v in range(n):
        for u in range(v):
            du,dv=u<s,v<s;a,b=B[u],B[v]      # u<v, so if exactly one is a detector it is u
            if k=='RED':
                if du and dv:continue
                if not du and not dv:
                    if len(a^b)<2:return False
                elif not (a^b)-{u}:return False
            elif k=='DET':
                if du and dv:
                    if a==b:return False
                elif not du and not dv:
                    if len(a-b)<2 and len(b-a)<2:return False
                elif len(b-a)<2 and len(a-b)<1:return False
            elif len((a^b)-{u,v})<3-du-dv:return False
    return True
if __name__=='__main__':
    rng=random.Random(3);d0,d1,mul=int(sys.argv[1]),int(sys.argv[2]),float(sys.argv[3]);c=0;why={};less=0;ex=0
    for d in range(d0,d1+1):
        lo=int(mul*(d+2)**2)
        for n in range(lo,int(float(sys.argv[4])*(d+2)**2) if len(sys.argv)>4 else lo+2*(d+2)+2):
            if n*d%2:continue
            for k in('RED','DET','ERR'):
                s,E,m=build(k,d,n,rng);c+=1
                a,q={'RED':(2,d+1),'DET':(3,d+2),'ERR':(3,d+1)}[k];ex+=s!=-(-a*n//q)
                if E is None or not valid(k,d,n,s,E):why.setdefault((k,d,m if E is None else 'INVALID'),[]).append(n)
                elif valid(k,d,n,s-1,E):less+=1
    print('d',d0,'-',d1,'from n =',mul,'(d+2)^2'+(' to '+sys.argv[4]+' (d+2)^2' if len(sys.argv)>4 else ''),': cases',c,'(exceptional',ex,') failed',why,'; still valid with one detector less',less)
    sys.exit(bool(why or less))
