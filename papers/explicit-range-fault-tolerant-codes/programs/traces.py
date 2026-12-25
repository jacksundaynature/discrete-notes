"""The construction of Sections 2 to 6.
traces.py main | alternative : degrees and s as in the theorems (s>=2d+C); the properties 1-4 of the traces are checked.
traces.py small : small d, blocks shorter than the proof needs, simulated annealing instead of the exchanges of Lemma 7; the code is checked from the definitions."""
import sys,random,math
from setup import *
from bbg import triples
def deal(B,r,NB,forb,rng):
    """Lemma 7: deal, then exchange memberships at random until no pair is forbidden or repeated"""
    L=[u for u in B for _ in range(r[u])];A=[L[i::NB] for i in range(NB)];cnt={}
    if not 3*NB<=len(L)<=4*NB or max(r[u] for u in B)>NB:return None
    def add(x,Y,t):
        for y in Y:q=frozenset((x,y));cnt[q]=cnt.get(q,0)+t
    for a in A:
        for j in range(len(a)):add(a[j],a[:j],1)
    rel=lambda x,y:x==y or y in forb[x] or cnt.get(frozenset((x,y)),0)>0
    todo=True;sw=0
    while todo:
        todo=False
        for ia,a in enumerate(A):
            for j in range(len(a)):
                x=a[j]
                if not any(y in forb[x] or cnt[frozenset((x,y))]>1 for y in a if y!=x):continue
                todo=True;R=a[:j]+a[j+1:]
                for _ in range(20000):
                    ib=rng.randrange(NB);jb=rng.randrange(len(A[ib]));z=A[ib][jb];Z=A[ib][:jb]+A[ib][jb+1:]
                    if ib!=ia and not any(rel(z,y) for y in R) and not any(rel(x,y) for y in Z):break
                else:return None
                add(x,R,-1);add(z,Z,-1);a[j]=z;A[ib][jb]=x;add(z,R,1);add(x,Z,1);sw+=1
    return A,sw
def anneal(B,r,NB,forb,rng):
    L=[u for u in B for _ in range(r[u])]
    if not 3*NB<=len(L)<=4*NB:return None
    for _ in range(5):
        A=[L[i::NB] for i in range(NB)];cnt={};lim=400000
        prs=lambda a:[(min(x,y),max(x,y)) for i,x in enumerate(a) for y in a[:i]]
        cst=lambda p:9 if p[0]==p[1] else (cnt.get(p,0)>1)+(p[1] in forb[p[0]])
        for a in A:
            for p in prs(a):cnt[p]=cnt.get(p,0)+1
        for it in range(lim):
            if it%2000==0 and sum(cst(p) for a in A for p in prs(a))==0:return A,it
            i,j=rng.randrange(NB),rng.randrange(NB)
            if i==j:continue
            x,y=rng.randrange(len(A[i])),rng.randrange(len(A[j]));ps=prs(A[i])+prs(A[j]);o=sum(map(cst,ps))
            if o==0 and rng.random()<.9:continue
            for p in ps:cnt[p]-=1
            A[i][x],A[j][y]=A[j][y],A[i][x];pn=prs(A[i])+prs(A[j])
            for p in pn:cnt[p]=cnt.get(p,0)+1
            w=sum(map(cst,pn))
            if w>o and rng.random()>math.exp((o-w)/(.5*(1-it/lim)+.05)):
                for p in pn:cnt[p]-=1
                A[i][x],A[j][y]=A[j][y],A[i][x]
                for p in ps:cnt[p]+=1
    return None
def build(k,d,n,t,D,m,longest,place,rng):
    s,delta=F(k,d,n);H,P,forb,g=detectors(k,d,s,delta)
    if s<=2*(D+3*t-1):return 's too small'
    r=[x-3*t for x in g];size=blocks(k,s,m)
    if min(r)<1 or max(size)>longest:return 'blocks'
    if any(min((u-v)%s,(v-u)%s)>=D for u in range(s) for v in forb[u]):return 'forbidden pair too long'
    N=n-s-len(P)-t*s;X=sum(r)-3*N;Bs=[];p=0
    for z in size:Bs.append(range(p,p+z));p+=z
    sm=[sum(r[u] for u in B) for B in Bs];x=[a%3 for a in sm];left=X-sum(x)
    if any(x[1:]) or left<0 or left%3:return 'allocation'
    for i in range(len(x)):
        while left and 4*(x[i]+3)<=sm[i]:x[i]+=3;left-=3
    if left:return 'X does not fit'
    A=[[i,(i+a)%s,(i+c)%s] for a,_,c in triples(D,t) for i in range(s)];sw=0
    for B,a,y in zip(Bs,sm,x):
        q=place(B,r,(a-y)//3,forb,rng)
        if q is None:return 'exchange failed'
        A+=q[0];sw+=q[1]
    lem=all(a>6*max(r)*(1+3*max(r)+FORB[k]) for a in sm)
    return s,H,P,forb,g,A,X,sw,lem,(min(size),max(size))
def check(s,forb,g,A,N):
    """properties 1-4 of Section 2, independent of how A was made; one byte for every ordered pair"""
    c=[0]*s;seen=bytearray(s*s)
    if len(A)!=N:return 'number'
    for a in A:
        if len(set(a))!=len(a) or len(a) not in(3,4):return 'size'
        for i,u in enumerate(a):
            c[u]+=1
            for v in a[:i]:
                q=min(u,v)*s+max(u,v)
                if v in forb[u]:return 'forbidden pair'
                if seen[q]:return 'repeated pair'
                seen[q]=1
    return 'ok' if c==g else 'degrees'
def swap_control(A,forb):
    """exchange two memberships such that all sizes and degrees stay and one pair is repeated"""
    a=A[-1];x,y=a[0],a[1]
    at={}
    for i,c in enumerate(A):
        for u in c:at.setdefault(u,[]).append(i)
    for i in at[y]:
        if A[i] is a:continue
        for z in A[i]:
            if z==y or z in a or any(z in forb[u] for u in a[1:]):continue
            for j in at[z]:
                b=A[j]
                if j==i or x in b or any(x in forb[u] for u in b if u!=z):continue
                A=A[:];A[-1]=[z]+a[1:];A[j]=[x if u==z else u for u in b];return A
def definitions(k,d,n,s,H,P,A,drop=False):
    """N(v) and S are determined by H and the traces.  Edges between non-detectors with the needed degrees exist by the Erdos-Gallai inequalities; they are not built.  Connectedness is checked without them."""
    T=[list(p) for p in P]+A;need=sorted((d-len(a) for a in T),reverse=True);M=len(need)
    if M!=n-s or need[-1]<0 or sum(need)%2:return 'residual'
    pre=0;cnt=[0]*(d+1)
    for x in need:cnt[x]+=1
    for i in range(1,min(M,d+2)+1):                  # for i>d+1 the inequality holds, since all needs are <=d
        pre+=need[i-1];cnt[need[i-1]]-=1
        if pre>i*(i-1)+sum(c*min(x,i) for x,c in enumerate(cnt)):return 'residual'
    G=[set() for _ in range(n)]
    for a,b in H+[(u,s+i) for i,a in enumerate(T) for u in a]:
        if a==b or b in G[a]:return 'not simple'
        G[a].add(b);G[b].add(a)
    if any(len(G[u])!=d for u in range(s)):return 'not regular'
    q=[0];seen={0}
    while q:
        for y in G[q.pop()]:
            if y not in seen:seen.add(y);q.append(y)
    if len(seen)!=n:return 'not connected'
    lim=s-1 if drop else s;B=[{y for y in x if y<lim} for x in G];det=lambda v:v<lim;C=[B[v]|({v} if det(v) else set()) for v in range(n)]
    if any(len(x)<(3 if k[:3]=='ERR' else 2) for x in C):return 'invalid'
    # vertices whose sets N[v] and S have no common element satisfy the conditions, by the sizes just checked; compare all others
    at=[[] for _ in range(lim)]
    for v in range(n):
        for u in C[v]:at[u].append(v)
    for L in at:
        for i,b in enumerate(L):
            for a in L[:i]:
                u,v=min(a,b),max(a,b);x,y=(C[u],C[v]) if k[4:]=='IC' else (B[u],B[v])
                if k=='ERR:IC':ok=len(x^y)>=3
                elif k=='DET:IC':ok=len(x-y)>=2 or len(y-x)>=2
                elif k=='ERR:LD':ok=len((x^y)-{u,v})>=3-det(u)-det(v)
                elif det(v):ok=x!=y
                elif det(u):ok=len(y-x)>=2 or len(x-y)>=1
                else:ok=len(x-y)>=2 or len(y-x)>=2
                if not ok:return 'invalid'
    return 'ok'
def large(main,rng):
    bad=c=0
    for k in PAR:
        m,D0,r0,d0,C=(MAIN if main else ALT)[k];p,q0=PAR[k];step=12 if main else 6
        for d,s0 in [(d0+i,2*(d0+i)+C+j) for i in range(3) for j in(0,1)]+[(d0+step,2*(d0+step)+C)]:
            t,D=order(k,d,main);q=q0(d);n=q*(s0-1)//p+1+(d%3)*q//(3*p);n+=n*d%2;s=F(k,d,n)[0]
            assert (t-2*D+1)%4==0 and s>=2*d+C
            R=build(k,d,n,t,D,m,D0,deal,rng)
            if isinstance(R,str):print(k,d,n,'FAILED',R,flush=True);bad+=1;continue
            s,H,P,forb,g,A,X,sw,lem,z=R;N=n-s-len(P);v=check(s,forb,g,A,N);ctl=[check(s,forb,g,swap_control(A,forb),N)]
            if d==d0 and s0==2*d+C:
                a=A[-1];u=a[1];w=min(forb[u]);A2=A[:];A2[-1]=[u,w]+a[2:] if w not in a[2:] else [u,w,a[0]];ctl.append(check(s,forb,g,A2,N))
                ctl.append(check(s,forb,g,A[:-1]+[a[:2]],N));ctl.append(check(s,forb,g,A[:-1],N))
                z2=next(y for y in range(s) if y not in forb[a[0]] and y not in a and all(not(y in b and (a[0] in b)) for b in A));y0=g[:];y0[z2]+=1;ctl.append(check(s,forb,y0,A,N))
            want=['repeated pair','forbidden pair','size','number','degrees'][:len(ctl)];ok=v=='ok' and lem and ctl==want;bad+=not ok;c+=1
            print(k,'d',d,'n',n,'s',s,'=2d+%d'%(s-2*d),'t',t,'D',D,'blocks',z,'4-sets',X,'exchanges',sw,'| (3) holds',lem,'| traces',v,'| controls rejected:',', '.join(ctl),flush=True)
    print('large','main' if main else 'alternative','cases',c,'failures',bad);return bad
def small(rng):
    bad=c=0
    for k,(D,m,r,js) in {'DET:LD':(24,18,3,4),'ERR:LD':(24,18,3,4),'DET:IC':(40,27,4,1),'ERR:IC':(44,30,4,2)}.items():
        t=2*D-1;d=3*t+r+LOSS[k];p,q0=PAR[k];q=q0(d);v=[]
        for s0 in range(2*(7*D-4)+1,2*(7*D-4)+1+js):
            top=q*s0//p;lo=q*(s0-1)//p+1
            for n in sorted({top-top*d%2,lo+lo*d%2,(lo+top)//2+((lo+top)//2)*d%2}):
                R=build(k,d,n,t,D,m,D,anneal,rng)
                if isinstance(R,str):print(k,d,n,'FAILED',R);bad+=1;continue
                s,H,P,forb,g,A,X,sw,lem,z=R;a=(check(s,forb,g,A,n-s-len(P)),definitions(k,d,n,s,H,P,A),definitions(k,d,n,s,H,P,A,True));bad+=a!=('ok','ok','invalid');v.append(n);c+=1
        print(k,'d',d,'cases',len(v),'n',min(v),'-',max(v),'| traces, code and connectedness ok; without the last detector invalid',flush=True)
    print('small cases',c,'failures',bad);return bad
if __name__=='__main__':
    rng=random.Random(5);w=sys.argv[1];bad=small(rng) if w=='small' else large(w=='main',rng);sys.exit(bool(bad))
