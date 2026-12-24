"""Check of the charging in Section 4.1 (c = 1/2; kappa is kappa' of the paper), on random courses in random graphs.  usage: charge_half.py SEED GRAPHS COURSES
In every course (several vertices can learn the rumour at once) the program finds the losing singles (k=1, hub u, e, N) and all double sets (k=2, set Q = pair and common neighbours; charged with lambda whether their loss is positive or not),
builds the groups of the proof and checks that the groups are disjoint and that every group pays its losses with kappa for every vertex."""
import random,sys
random.seed(int(sys.argv[1]));K=1.5-2**.5;beta=lambda e:2**.5/(1+(1+1/e)**.5)-.5;c={};typ={};hi=0
def chk(k,v,ctl=False):b=c.setdefault(('control ' if ctl else '')+k,[0,0]);b[0]+=1;b[1]+=not v
def graph():
    nb=[]
    def new():nb.append(set());return len(nb)-1
    def edge(u,v):
        if u!=v:nb[u].add(v);nb[v].add(u)
    if random.random()<.3:                                        # sparse random connected graph
        n=random.randint(5,16)
        for i in range(n):
            new()
            if i:edge(i,random.randrange(max(0,i-4),i))
        for _ in range(random.randint(0,2*n)):
            u=random.randrange(n);edge(u,max(0,min(n-1,u+random.randint(-4,4))))
        return nb
    ends=[new()]
    for _ in range(random.randint(1,6)):                          # chain of gadgets: complete graphs, doubles, single vertices, stars at one vertex
        t=random.random()
        if t<.3:
            V=[new() for _ in range(random.choice((1,2,3,4,6,9)))]
            for i,u in enumerate(V):
                for v in V[:i]:edge(u,v)
            edge(random.choice(ends),V[0]);ends=[random.choice(V)]
        else:                                                     # v1, v2 adjacent, m common neighbours, a hub joined to a part of them
            v1,v2=new(),new();edge(v1,v2);u=random.choice(ends);edge(u,v1);edge(random.choice(ends),v2);M=[new() for _ in range(random.choice((1,1,2,3,5,9)))]
            for w in M:edge(v1,w);edge(v2,w)
            z=random.random()
            if z<.3:h=random.choice((v1,v2))
            elif z<.6:h=M[0]
            else:h=new();edge(h,random.choice(M))
            q=random.choice((0,.5,1,1))
            for w in M+[v1]:
                if random.random()<q and not(w==v1 and h not in M and random.random()<.5):edge(h,w)
            ends=[h] if random.random()<.7 else [h,random.choice((v2,M[-1]))]
        if random.random()<.5:                                    # new vertices behind the hub, through one vertex
            v=new();edge(ends[0],v);X=[new() for _ in range(random.choice((1,1,2,3)))]
            for x in X:edge(v,x)
            if random.random()<.4 and len(X)>1:edge(X[0],X[1])
            ends=[v] if random.random()<.4 else X[:2]
    return nb
def course(nb,s,seq):
    n=len(nb);S={s};out=[]
    while len(S)<n:
        B=[v for v in range(n) if v not in S and nb[v]&S];Bs=set(B);k=len(B)
        if k==1:
            v=B[0];I=nb[v]&S;N=len(nb[v]-S)
            u=next(iter(I));e=len(nb[u])-1;L=e*N/(e+N+1)-N/2 if len(I)==1 else 0
            out.append(('s',frozenset(S),v,I,u,e,L))
        elif k==2:
            a,b=B;M=(nb[a]&nb[b])-S;I=(nb[a]&S,nb[b]&S)
            if b in nb[a] and M and len(I[0])==len(I[1])==1:out.append(('d',frozenset(S),(a,b),M,I,len(M)/(2*(len(nb[a])+len(nb[b])-4+3))))
        H=[random.choice(B)] if seq else [v for v in B if random.random()<.5] or [random.choice(B)]
        S|=set(H)
    return out
for _ in range(int(sys.argv[2])):
    nb=graph();n=len(nb)
    if n<3:continue
    for _ in range(int(sys.argv[3])):
        o=course(nb,random.randrange(n) if random.random()<.3 else 0,random.random()<.5);dbl=[x for x in o if x[0]=='d'];sin=[x for x in o if x[0]=='s']
        Q=[set(x[2])|x[3] for x in dbl];lam=[x[5] for x in dbl];tot=sum(lam)
        for a in range(len(Q)):
            for b in range(a):chk('Q sets disjoint and Q inside later doubles',not Q[a]&Q[b] and Q[b]<=dbl[a][1])
        J=[]                                                      # losing singles: (A without x, x, e, L, last double or None)
        for j,x in enumerate(sin):
            _,S,v,I,u,e,L=x
            if L<=1e-12:continue
            tot+=L;prev=sin[j-1][1] if j else frozenset();D=S-prev;chk('hub in the last block, e >= 3',u in D and e>=3);A={u}|(nb[u]&D);case=1
            if j and u==sin[j-1][2]:
                if len(sin[j-1][3])>=2:case=3;A|=nb[u]&(prev-(sin[j-2][1] if j>1 else frozenset()))
                else:case=2
            chk('size of A: e+1, in case 2 e',len(A)==(e if case==2 else e+1));t=max((i for i,y in enumerate(dbl) if y[1]<S),default=None);y=None;ty='no double before'
            if t is not None:
                a,b=dbl[t][2];chk('hub not informed at the last double',u not in dbl[t][1])
                if u in (a,b):ty='u in the pair';y=next(iter(nb[u]&dbl[t][1]));chk('u in the pair: not case 2',case!=2)
                elif u in dbl[t][3]:ty='u common neighbour'
                else:ty='u other'
                old=set().union(*Q[:t]) if t else set();chk('N(u) meets older Q at most in x',(nb[u]|{u})&old<={y})
            typ[ty]=typ.get(ty,0)+1;typ['case %d'%case]=typ.get('case %d'%case,0)+1;J.append([A,y,e,L,t])
        used=[];ok=True;okc=True                                  # groups: (vertices, sum of losses)
        lost={}                                                   # vertices taken from Q[i] by the only single after the next double
        for g in J:
            t=g[4];same=[h for h in J if h[4]==t and t is not None]
            if len(same)==1 and g[1] is not None:
                for i in range(t):
                    if g[1] in Q[i]:lost.setdefault(i,set()).add(g[1]);typ['x taken from an older Q']=typ.get('x taken from an older Q',0)+1
        chk('at most one vertex lost, not in A of the own single',all(len(v)==1 for v in lost.values()))
        for g in J:
            A,y,e,L,t=g;same=[h for h in J if h[4]==t and t is not None]
            if len(same)==1:G=A|(Q[t]-lost.get(t,set()));need=L+lam[t]
            elif len(same)>1:
                G=A-{y};need=L;typ['several singles after one double']=typ.get('several singles after one double',0)+1
                if same[0] is g:need=sum(h[3] for h in same)+lam[t];G=set().union(*(h[0]-{h[1]} for h in same))
                else:continue
            else:G=A;need=L
            used.append((G,need))
        for i in range(len(Q)):
            if not any(h[4]==i for h in J):used.append((Q[i]-lost.get(i,set()),lam[i]))
        chk('every group pays its losses',all(x<=K*len(G)+1e-12 for G,x in used));chk('every group pays its losses with kappa/2',all(x<=K/2*len(G)+1e-12 for G,x in used),1)
        chk('groups disjoint',sum(len(G) for G,_ in used)==len(set().union(*(G for G,_ in used))) if used else True)
        chk('sum of all losses <= kappa n',tot<=K*n+1e-12);chk('sum of all losses <= 0.4 kappa n',tot<=.4*K*n+1e-12,1);chk('sum of all losses <= kappa (n-1)',tot<=K*(n-1)+1e-12);hi=max(hi,tot/(n-1))
for k,(a,b) in sorted(c.items()):print(f'{k:52s} tested {a:8d} failures {b}')
print('types',dict(sorted(typ.items())),' largest sum/(n-1) %.5f, kappa %.5f'%(hi,K))
sys.exit(3 if any((b>0)!=k.startswith('control') for k,(a,b) in c.items()) else 0)
