"""builds the graphs literally as in Section 5 of paper.md (with Lemma 5 as in Section 4), without the other programs, and checks them from the definitions.
usage: check_text.py dmax"""
import sys
def lemma(r,g,forb):
    """r: numbers r_j; forb: set of types (x,y,t), x<=y.  returns triples of (layer,position)"""
    typ=lambda x,y,t:(x,y,min(t%g,-t%g)) if x==y else ((x,y,t%g) if x<y else (y,x,-t%g))
    used={typ(*t) for t in forb};r=list(r);sig=sum(r)%3;T=[]
    J=[j for j in range(len(r)) if r[j]>0][:sig];assert len(J)==sig and g%3==0
    for j in J:
        assert typ(j,j,g//3) not in used;used.add(typ(j,j,g//3));r[j]-=1;T+=[tuple((j,(i+k*g//3)%g) for k in range(3)) for i in range(g//3)]
    lst=[j for j in range(len(r)) for _ in range(r[j])]
    m=len(lst)//3;groups=[(lst[i],lst[i+m],lst[i+2*m]) for i in range(m)]
    for a,b,c in groups:
        def good(x,y,t):return typ(x,y,t) not in used and not(x==y and (t%g==0 or 2*t%g==0))
        for p,q in ((p,q) for p in range(g) if good(a,b,p) for q in range(g)):
            D=[typ(a,b,p),typ(a,c,q),typ(b,c,q-p)]
            if good(a,c,q) and good(b,c,q-p) and len(set(D))==3:break
        else:return None
        used|=set(D);T+=[((a,i),(b,(i+p)%g),(c,(i+q)%g)) for i in range(g)]
    return T
def assemble(d,g,layers,H,sets):
    ns=g*layers;n=ns+len(sets);A=[set() for _ in range(n)];ident=lambda x:x[0]*g+x[1]%g
    def edge(u,v):assert u!=v and v not in A[u];A[u].add(v);A[v].add(u)
    for u,v in H:edge(ident(u),ident(v))
    cl={}
    for i,s in enumerate(sets):
        assert len({ident(x) for x in s})==len(s);cl.setdefault(len(s),[]).append(ns+i)
        for x in s:edge(ns+i,ident(x))
    for k,V in cl.items():
        m=len(V);r=d-k;assert m%2==0
        if m<=r:return None      # g too small
        for j in range(1,r//2+1):
            for i in range(m):edge(V[i],V[(i+j)%m])
        if r%2:
            for i in range(m//2):edge(V[i],V[i+m//2])
    return A,ns
def red(d,h):
    H=[((0,i),(1+j,i)) for i in range(h) for j in range(3)];R=range(h)
    S=[((0,i),(1,i+t)) for i in R for t in range(1,d-2)]+[((2,i),(3,i+j)) for i in R for j in range(d-2)]+[((1,i),(2,i+1)) for i in R]+[((1,i),(3,i)) for i in R]
    return assemble(d,h,4,H,S)
def types(H,layers,g):
    N={(l,i):{(l,i)} for l in range(layers) for i in range(g)}
    for u,v in H:u=(u[0],u[1]%g);v=(v[0],v[1]%g);N[u].add(v);N[v].add(u)
    return {(x[0],y[0],(y[1]-x[1])%g) for s in N.values() for x in s for y in s if x!=y and x[0]<=y[0]}
def det(d,h):
    R=range(h);H=[((0,i),(1,i)) for i in R]+[((0,i),(2,i)) for i in R]+[((0,i),(2,i+1)) for i in R]   # c a m
    T=lemma((d-3,d-1,d-3),h,types(H,3,h)|{(2,2,h//2)})
    return T and assemble(d,h,3,H,[((2,i),(2,i+h//2)) for i in range(h//2)]+T)
def err(d,g):
    e=(0,1,3);R=range(g);H=[((0,i),(2+t,i)) for i in R for t in range(3)]+[((1,i+e[t]),(2+t,i)) for i in R for t in range(3)]
    f=types(H,5,g);assert all(x!=y for x,y,_ in f);T=lemma((d-3,d-3,d-2,d-2,d-2),g,f)
    return T and assemble(d,g,5,H,T)
def code(kind,A,S):
    n=len(A);N=[(A[v]|{v})&S for v in range(n)];lo=3 if kind=='ERR' else 2
    if min(map(len,N))<lo:return False
    for u in range(n):
        for v in range(u):
            a=len(N[u]-N[v]);b=len(N[v]-N[u])
            if (max(a,b)<2) if kind=='DET' else (a+b<lo):return False
    return True
bad=0;Q={'RED':lambda d:(4,2*d+1),'DET':lambda d:(18,6*d+7),'ERR':lambda d:(15,5*d+3)}
for kind,f,d0,step in (('RED',red,3,2),('DET',det,4,12),('ERR',err,3,6)):
    out=[]
    for d in range(d0,int(sys.argv[1])+1):
        g=step*((d+step)//step) if kind=='RED' else step
        while 1:
            assert g<3000
            r=f(d,g)if g>6 or kind=='RED' else None
            if r and (kind!='DET' or g>=12):
                A,s=r
                assert code(kind,A,set(range(s)));break      # a finished graph must be correct; only 'g too small' is skipped
            g+=step
        seen={0};st=[0]
        while st:
            for w in A[st.pop()]-seen:seen.add(w);st.append(w)
        p,q=Q[kind](d);ok=all(len(a)==d for a in A) and len(seen)==len(A) and s*q==p*len(A);c=code(kind,A,set(range(1,s)));bad+=(not ok) or c;out.append((d,g,len(A)))
    print(kind,'(degree, g or h, vertices):',out)
print('regular, connected, code, equality, control fails: problems',bad);sys.exit(bad>0)
