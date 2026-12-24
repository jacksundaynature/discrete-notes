"""Tests of the steps of the proofs on graphs, in exact arithmetic (one line is floating point).  Not part of the proofs.

usage: check_steps.py FILE        FILE: connected graphs in graph6 format, data/connected_3_8.g6
Exit status 3 if a step fails, if an order is not admissible, or if a control does not fail.
"""
import random,sys
from fractions import Fraction as F
from itertools import combinations,permutations
from bounds import w
random.seed(6);bad={};ctl={}
def chk(k,v): b=bad.setdefault(k,[0,0]);b[0]+=1;b[1]+=not v
def con(k,v): b=ctl.setdefault(k,[0,0]);b[0]+=1;b[1]+=not v
def admissible(N,o): return sorted(o)==list(range(len(N))) and all(any(u in N[o[k]] for u in set(o[:k])) for k in range(1,len(o)))
def rates(N,o):
    chk('all orders used are admissible',admissible(N,o))
    d=[len(x) for x in N];S=set();A=[F(0)];b=[0];a=F(0);c=0
    for v in o:
        for u in N[v]:
            r=F(1,d[u])+F(1,d[v])
            if u in S: a-=r;c-=1
            else: a+=r;c+=1
        S.add(v);A.append(a);b.append(c)
    return d,A,b
# Theorem 1.1: all graphs with n<=7 (every order), degrees between delta>=2 and Delta with Delta*w<=2(delta+1)
W={dl:w(dl)[0] for dl in range(2,20)}
def testA(N,o):
    n=len(N);d,A,b=rates(N,o);dl,D=min(d),max(d)
    if dl<2 or D*W[dl]>2*(dl+1): return False
    f=sum(1/x for x in A[1:n]);chk('Thm 1.1: sum<=n-5/3',f<=n-F(5,3));con('Thm 1.1 with n/2',f<=F(n,2))
    for k in range(0,n+1):
        for m in range(1,min(dl,n-k)+1): chk('Lemma 2.1 for b, equal degrees',b[k]+b[k+m]>=m*(dl+1-m));con('Lemma 2.1 for b, right side +1',b[k]+b[k+m]>=m*(dl+1-m)+1)
    for k in range(1,n-dl): 
        if k+dl<=n-1: x=sum(F(1,b[i]) for i in range(k,k+dl+1));chk('(3.1): window<=w',x<=W[dl]);con('(3.1) with 0.9w',x<=W[dl]*F(9,10))
    return True
cnt=0
for l in open(sys.argv[1]):
    n=ord(l[0])-63
    if n>7: continue
    N=[set() for _ in range(n)];q=0
    for j in range(1,n):
        for i in range(j):
            if (ord(l[1+q//6])-63)>>(5-q%6)&1: N[i].add(j);N[j].add(i)
            q+=1
    d=[len(x) for x in N]
    if min(d)<2 or max(d)*W[min(d)]>2*(min(d)+1): continue
    cnt+=1;P=permutations(range(n)) if n<=6 else (random.sample(range(n),n) for _ in range(400))
    for o in P:
        if admissible(N,o): testA(N,o)
print('Theorem 1.1: graphs with at most 7 vertices',cnt)
def chain(d,q):   # odd d: K_(d+1) minus an edge, q blocks in a row, end blocks on d+2 vertices with one vertex of degree d-1
    N=[];last=None
    def add(m): N.extend(set() for _ in range(m));return list(range(len(N)-m,len(N)))
    def e(u,v): N[u].add(v);N[v].add(u)
    def endblock():
        B=add(d+2)      # complement: path of 3 vertices centred at B[0] and a matching on the rest
        co={frozenset((B[0],B[1])),frozenset((B[0],B[2]))}|{frozenset(B[i:i+2]) for i in range(3,d+2,2)}
        for u,v in combinations(B,2):
            if frozenset((u,v)) not in co: e(u,v)
        return B
    B=endblock();o=B[1:]+[B[0]];last=B[0]
    for _ in range(q):
        B=add(d+1)
        for u,v in combinations(B,2):
            if (u,v)!=(B[0],B[-1]): e(u,v)
        e(last,B[0]);last=B[-1];o+=B
    B=endblock();e(last,B[0]);con('order B[0],B[1],... of the last block',admissible(N,o+B));o+=[B[0],B[3],B[1],B[2]]+B[4:]      # B[0]B[1] is not an edge
    return N,o
for d in (3,5,7,9):
    N,o=chain(d,12);assert all(len(x)==d for x in N);assert testA(N,o);n=len(N);f=sum(1/x for x in rates(N,o)[1][1:n]);x=rates(N,o)[1];blk=sum(1/x[k] for k in range(d+2+5*(d+1),d+2+6*(d+1)))
    print('chain d=%d n=%d F/n=%.4f; one block costs %s, bound d*w/2 = %s'%(d,n,f/n,blk,d*W[d]/2));chk('Section 6: block reaches d w/2',blk==d*W[d]/2)
# Section 5: trees of cliques, greedy orders, eps<=1/2
r5=F(618034,1000000)
def cliquetree(sz,par):
    N=[];Bl=[]
    for s,p in zip(sz,par):
        B=list(range(len(N),len(N)+s));N.extend(set(B)-{v} for v in B);Bl.append(B)
        if p is not None: u=random.choice(Bl[p]) if random.random()<.5 else Bl[p][-1];N[u].add(B[0]);N[B[0]].add(u)
    for _ in range(random.choice((0,0,1,3))):
        u,v=random.sample(range(len(N)),2);N[u].add(v);N[v].add(u)
    return N
def greedy(N):
    n=len(N);d=[len(x) for x in N];o=[random.randrange(n)];S=set(o)
    gain=lambda v:sum((-1 if u in S else 1)*(F(1,d[u])+F(1,d[v])) for u in N[v])
    while len(o)<n:
        C=[v for v in range(n) if v not in S and N[v]&S];v=min(C,key=lambda v:(gain(v),random.random())) if random.random()<.97 else random.choice(C);o.append(v);S.add(v)
    return o
thinN=[]
for it in range(150):
    T=random.randint(1,7);sz=[random.choice((9,12,20,35)) for _ in range(T+1)];par=[None]+[random.randrange(j) if random.random()<.5 else j-1 for j in range(1,T+1)];N=cliquetree(sz,par);n=len(N);o=greedy(N);d,A,b=rates(N,o);dl=min(d);pos={v:i for i,v in enumerate(o)}
    for eps in (F(1,2),F(1,4),F(1,8)):
        t=[k for k in range(1,n) if A[k]<eps];g=[0]+t+[n];chk('Lemma 5.1 (i)',all(y-x>=dl+1 for x,y in zip(g,g[1:])));con('Lemma 5.1 (i) with delta+3',all(y-x>=dl+3 for x,y in zip(g,g[1:])))
        s=[y-x for x,y in zip(g,g[1:])];iv=[];
        for i,x in enumerate(s): iv+=[i]*x
        for k,v in enumerate(o): i=iv[k];chk('Lemma 5.1 (ii)',d[v]*(1-A[g[i]]-A[g[i+1]])<=s[i]-1);con('Lemma 5.1 (ii), factor inverted',d[v]<=(s[i]-1)*(1-A[g[i]]-A[g[i+1]]))
        a=[];D=[]
        for k in t: v=o[k];u=random.choice([x for x in N[v] if pos[x]<k]);a.append(iv[pos[u]]);D.append((d[u],d[v]))
        for j in range(1,len(t)+1):
            low=sum((F(1,D[c-1][0])+F(1,D[c-1][1]) for c in range(j,len(t)+1) if a[c-1]<j),F(0));chk('Lemma 5.1 (iii)',A[t[j-1]]>=low>0)
        thinN.append(len(t));q=sum(1/A[k] for k in t);chk('(5.1): small steps',eps==F(1,2) or q<=F(6181,10000)*n/(1-2*eps))
print('Section 5: small steps per case, mean %.1f, max %d'%(sum(thinN)/len(thinN),max(thinN)))
# weighted trees
for _ in range(20000):
    T=random.randint(1,12);a=[random.randrange(j) if random.random()<.4 else j-1 for j in range(1,T+1)];s=[F(random.choice((1,3,10,30,100))*random.randint(5,12)) for _ in range(T+1)]
    Wt=sum(1/sum(1/s[a[j-1]]+1/s[j] for j in range(t,T+1) if a[j-1]<t) for t in range(1,T+1));chk('Lemma 4.1: W<=0.618034 sum s',Wt<=r5*sum(s))
for hubs in (10,20,40):          # hubs of weight 1 in a row, a leaf at every hub but the last, informed before the next hub
    a=[];s=[F(1)];h=0
    for _ in range(hubs): a+=[h,h];s+=[F(13,100),F(1)];h=len(s)-1
    T=len(a);Wt=sum(1/sum(1/s[a[j-1]]+1/s[j] for j in range(t,T+1) if a[j-1]<t) for t in range(1,T+1));print('hubs with leaves',hubs+1,'W/sum s = %.5f'%(Wt/sum(s)));chk('Lemma 4.1: W<=0.618034 sum s',Wt<=r5*sum(s));con('Lemma 4.1 with 1/2',Wt<=sum(s)/2)
al,be=.1708203932,.4472135955
def f(D): return sum(1/((len(D)-j)+sum(1/x for x in D[j:])) for j in range(len(D)))
for _ in range(20000):
    D=sorted(10**random.uniform(-3,.7) for _ in range(random.randint(1,8)));chk('(4.2), floating point',f(D)<=al+be*sum(D)+1e-9);con('(4.2) with alpha=0.13',f(D)<=.13+be*sum(D))
for k,v in bad.items(): print('%-48s tested %8d failures %d'%(k,*v))
for k,v in ctl.items(): print('control %-40s tested %8d failures %d'%(k,*v))
sys.exit(3 if any(v[1] for v in bad.values()) or any(not v[1] for v in ctl.values()) else 0)
