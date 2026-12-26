"""Brute-force checks of identity (4), inequality (5), Proposition 6 (maximality of the graphs) and
Proposition 8 (three parallel isotropic lines).  Form x x' + d y y'.  Own field tables from graphs.py's construction."""
import itertools, random
from bounds import g
from graphs import field
def setup(p,m):
    q,A,M=field(p,m); neg=[A[a].index(0) for a in range(q)]
    return q,A,M,neg
def ctx(p,m,d):
    q,A,M,neg=setup(p,m); inv=[0]+[M[a].index(1) for a in range(1,q)]
    def B(u,v): return A[M[u[0]][v[0]]][M[d][M[u[1]][v[1]]]]
    def sub(X,Y): return (A[X[0]][neg[Y[0]]],A[X[1]][neg[Y[1]]])
    dirs=[(1,s) for s in range(q)]+[(0,1)]
    def direc(v): return dirs.index((1,M[v[1]][inv[v[0]]]) if v[0] else (0,1))
    perp=[next(j for j,e in enumerate(dirs) if B(u,e)==0) for u in dirs]
    def line(X,j): # label of the line through X with direction j
        s=dirs[j]
        return (j,X[0]) if s==(0,1) else (j,A[X[1]][neg[M[s[1]][X[0]]]])
    return q,B,sub,direc,perp,line
def right(E,c):
    q,B,sub,direc,perp,line=c; tri=iso=0
    for X in E:
        D=[direc(sub(Y,X)) for Y in E if Y!=X]
        for a,b in itertools.combinations(D,2):
            if perp[a]==b: tri+=a!=b; iso+=a==b
    return tri,iso
def stats(E,c):
    q,B,sub,direc,perp,line=c; n=len(E); f=sum(perp[j]==j for j in range(q+1)); D=q+1-f
    cnt={}
    for X in E:
        for j in range(q+1): k=line(X,j); cnt[k]=cnt.get(k,0)+1
    non=[a for (j,_),a in cnt.items() if perp[j]!=j]
    S=sum(a for a in non if a>1); Z=q*D-len(non); H=sum((a-4)*(a-5) for a in non if a>1)
    I=sum(a*(a-1)//2 for (j,_),a in cnt.items() if perp[j]==j); Del=D//2*n-S
    assert n*(n-1)-D*(14*n-20*q)==12*Del+20*Z+H+2*I
    return Del,Z,H,I,(D*g(n,2*q-n)+2*f*(n-q)<=n*(n-1)) if q<n<2*q else None
def grow(c,wtype,rng):
    q=c[0]; P=[(a,b) for a in range(q) for b in range(q)]; rng.shuffle(P); E=[]
    for X in P:
        t=right(E+[X],c)
        if t[0]==0 and (wtype or t[1]==0): E.append(X)
    return E
if __name__=='__main__':
    rng=random.Random(1)
    for p,m,d,name in [(3,1,1,'ell'),(3,1,2,'hyp'),(2,2,1,'char2'),(5,1,1,'hyp'),(5,1,2,'ell'),(7,1,1,'ell'),(7,1,3,'hyp'),(2,3,1,'char2'),(3,2,1,'hyp')]:
        c=ctx(p,m,d); mins=[]; big=0
        for w in (0,1):
            for _ in range(6):
                E=grow(c,w,rng); s=stats(E,c); assert min(s[:4])>=0; big=max(big,len(E))
                if not w: assert s[4] in (None,True)
        P=[(a,b) for a in range(c[0]) for b in range(c[0])]; s=stats(P,c)
        print(f"q={c[0]} {name}: identity and signs hold for 12 greedy sets (largest {big}); control, whole plane: Delta = {s[0]} (negative: {s[0]<0})")
    # witnesses from Table 1 in this program's coordinates: first 4-, 8-point sets by exhaustive growth
    def ext(E,C,c,n):
        if len(E)==n: return E
        for i,X in enumerate(C):
            if len(E)+len(C)-i<n: return None
            F=E+[X]
            if right(F,c)==(0,0):
                r=ext(F,[Y for Y in C[i+1:] if right(F+[Y],c)==(0,0)],c,n)
                if r: return r
    for p,m,d,n in [(3,1,2,4),(7,1,3,8)]:
        c=ctx(p,m,d); q=c[0]; E=ext([(0,0)],[(a,b) for a in range(q) for b in range(q) if (a,b)!=(0,0)],c,n); s=stats(E,c)
        print(f"q={q} R-set with {n} > q points: Delta,Z,H,I = {s[:4]}, inequality (5) holds: {s[4]}")
    # maximality of graphs (Proposition 6)
    for p,m,d,j,cc in [(3,2,None,1,1),(2,4,1,2,2),(5,2,1,1,5)]:
        q,A,M,neg=setup(p,m)
        if d is None:
            sq={M[a][a] for a in range(1,q)}; d=next(x for x in range(1,q) if neg[x] not in sq)
        c=ctx(p,m,d)
        def pw(a,e):
            r=1
            for _ in range(e): r=M[r][a]
            return r
        E=[(t,M[cc][pw(t,p**j)]) for t in range(q)]; assert right(E,c)==(0,0)
        q_,B,sub,direc,perp,line=c; S=set(E); bad=0
        for z in itertools.product(range(q),repeat=2):
            if z in S: continue
            # right triangle with vertex a in E and one leg to z
            ok=any(perp[direc(sub(z,a))]!=direc(sub(z,a)) and any(b!=a and direc(sub(b,a))==perp[direc(sub(z,a))] for b in E) for a in E)
            bad+=not ok
        print(f"q={q} graph j={j}: outside points that can be added without a right triangle: {bad}")
    # three isotropic lines x = 0, 1, t; split form x y' + x' y; p prime: largest right-triangle-free set
    def rt(P,Q,R,p):
        if ((Q[0]-P[0])*(R[1]-P[1])-(R[0]-P[0])*(Q[1]-P[1]))%p==0: return False      # on a line: allowed
        return any(((Y[0]-X[0])*(Z[1]-X[1])+(Z[0]-X[0])*(Y[1]-X[1]))%p==0 for X,Y,Z in ((P,Q,R),(Q,P,R),(R,P,Q)))
    for p in (3,5,7):
        res={}
        for t in range(2,p):
            pts=[(c,y) for c in (0,1,t) for y in range(p)]; N=len(pts); no=[[0]*N for _ in pts]
            for i,j,k in itertools.permutations(range(N),3):
                if rt(pts[i],pts[j],pts[k],p): no[i][j]|=1<<k
            best=0
            def rec(S,C):
                global best
                best=max(best,len(S))
                while C and len(S)+bin(C).count('1')>best:
                    i=(C&-C).bit_length()-1; C&=C-1; D=C
                    for s in S: D&=~no[i][s]
                    rec(S+[i],D)
            rec([],(1<<N)-1); res[t]=best
        print(f"p={p} three parallel isotropic lines x=0,1,t: largest right-triangle-free sets {res}, bound p+3 = {p+3}")
