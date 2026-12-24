# w=0001011, v=001. Exact computation in the number field K=Q(t0), t0^3+15t0^2+21t0-1=0 (0<t0<1). Standard library only.
import json,os,sys
from fractions import Fraction as F
w='0001011'; p=7
f=lambda t:t**3+15*t**2+21*t-1            # strictly increasing on (0,1), f(0)<0<f(1)
lo,hi=F(0),F(1)
for _ in range(260):
    m=(lo+hi)/2
    if f(m)<0: lo=m
    else: hi=m
class K:                                   # a+bt+ct^2
    __slots__=('c',)
    def __init__(s,*c): s.c=tuple(F(x) for x in c)+(F(0),)*(3-len(c))
    def __add__(s,o): o=k(o); return K(*[a+b for a,b in zip(s.c,o.c)])
    __radd__=__add__
    def __neg__(s): return K(*[-a for a in s.c])
    def __sub__(s,o): return s+(-k(o))
    def __rsub__(s,o): return k(o)-s
    def __mul__(s,o):
        o=k(o); q=[F(0)]*5
        for i,a in enumerate(s.c):
            for j,b in enumerate(o.c): q[i+j]+=a*b
        for d in (4,3): q[d-1]-=15*q[d]; q[d-2]-=21*q[d]; q[d-3]+=q[d]; q[d]=F(0)
        return K(*q[:3])
    __rmul__=__mul__
    def inv(s):                            # linear system of the multiplication matrix
        M=[(s*K(*[int(i==j) for i in range(3)])).c for j in range(3)]; G=[[M[j][i] for j in range(3)]+[F(int(i==0))] for i in range(3)]
        for c in range(3):
            q=next(i for i in range(c,3) if G[i][c]!=0); G[c],G[q]=G[q],G[c]; G[c]=[x/G[c][c] for x in G[c]]
            for i in range(3):
                if i!=c: G[i]=[x-G[i][c]*y for x,y in zip(G[i],G[c])]
        r=K(*[G[i][3] for i in range(3)]); assert r*s==K(1); return r
    def __truediv__(s,o): return s*k(o).inv()
    def __rtruediv__(s,o): return k(o)*s.inv()
    def __eq__(s,o): return s.c==k(o).c
    def sign(s):
        if s.c==(0,0,0): return 0          # f is irreducible over Q, so this is the only case of 0
        a,b,c=s.c; L=a+(b*lo if b>=0 else b*hi)+(c*lo*lo if c>=0 else c*hi*hi); H=a+(b*hi if b>=0 else b*lo)+(c*hi*hi if c>=0 else c*lo*lo)
        assert L>0 or H<0,'precision too low'; return 1 if L>0 else -1
    def val(s): return float(s.c[0]+s.c[1]*lo+s.c[2]*lo*lo)
def k(o): return o if isinstance(o,K) else K(o)
assert all(f(F(r))!=0 for r in (1,-1))      # no rational root -> irreducible
t=K(0,1); A=[[[ (t if r<=s else K(1))/(1-t) if w[r]==a else K(0) for s in range(p)] for r in range(p)] for a in '01']
def left(z,a): return [sum((z[r]*A[a][r][s] for r in range(p) if int(w[r])==a),K(0)) for s in range(p)]
def right(z,a): return [sum((A[a][r][s]*z[s] for s in range(p)),K(0)) for r in range(p)]
def add(*T): return [sum((c*v[i] for c,v in T),K(0)) for i in range(p)]
l2=12*t*t/((1-t)*(1-t)*(1-t))
def fixed(act,letters,idx):                # eigenvector of the cycle: (P-l2)P^2 z has the direction of eigenvalue 1 (the eigenvalues are 1,l2,0)
    def P(z):
        for a in letters: z=act(z,a)
        return z
    z=P(P([K(1)]*p)); z=add((K(1),P(z)),(-l2,z)); assert all((a-b).c==(0,0,0) for a,b in zip(P(z),z)); assert all(c.sign()>=0 for c in z) and any(c.sign()>0 for c in z); return z
def main(C,say=print):
    out={}
    for side,act,letters,cyc,ch,last,mid in (('L',left,(1,0,0),[(0,1),(1,0),(2,0)],[(2,1),(3,0),(4,0),(5,1),(6,0)],(7,0),5),('R',right,(0,0,1),[(0,0),(1,0),(2,1)],[(1,1),(3,0),(4,0),(5,1),(6,0),(7,0)],(8,1),6)):
        z=fixed(act,letters,None); s=sum(z,K(0)); z=[c/s for c in z]
        V=[z]; V.append(act(V[0],cyc[0][1])); V.append(act(V[1],cyc[1][1])); assert act(V[2],cyc[2][1])==V[0]
        ex=set(cyc)
        for i,a in ch: V.append(act(V[i],a)); ex.add((i,a))
        assert act(V[last[0]],last[1])==add((1-l2,V[0]),(l2,V[mid])); ex.add(last); assert l2.sign()>0 and (1-l2).sign()>0
        base=len(V); Sc=C[side]['scale']; V+=[[K(F(q,Sc)) for q in u] for u in C[side]['extra']]
        assert all(c.sign()>=0 for v in V for c in v); assert all(any(v[r].sign()>0 for v in V) for r in range(p))
        need={(i,a) for i in range(len(V)) for a in (0,1)}-ex; th=F(0)
        for i,a,co in C[side]['comb']:
            assert (i,a) in need; need.discard((i,a)); assert all(c>=0 for _,c in co); tot=F(sum(c for _,c in co),Sc); th=max(th,tot); assert tot<1
            lhs=act(V[i],a); rhs=add(*[(K(F(c,Sc)),V[j]) for j,c in co]) if co else [K(0)]*p
            assert all((b-c).sign()>=0 for b,c in zip(rhs,lhs)),(side,i,a)
        assert not need; say(side,'vertices',base,'+',len(V)-base,' edges of weight 1',len(ex),' contracting edges',len(C[side]['comb']),' largest coefficient sum %.6f'%float(th)); out[side]=(V,base)
    # Ends: cyclic shifts k=0..6 (read w from just after position k). Start e_k (e_7 for k=0), weight at the end t^{[r>k]} (constant for k=0)
    for kk in range(7):
        res=[]
        for side in 'LR':
            V,base=out[side]; g=[(v[(kk-1)%p] if side=='L' else sum(((t if kk and r+1>kk else K(1))*v[r] for r in range(p)),K(0))) for v in V]
            best=0
            for i in range(1,len(V)):
                if (g[i]-g[best]).sign()>0: best=i
            uniq=all(i==best or (g[best]-g[i]).sign()>0 for i in range(len(V))); res.append((best,uniq and best<base,max(g[i].val()/g[best].val() for i in range(len(V)) if i!=best)))
        say('cyclic shift',kk,w[kk:]+w[:kk],'start, maximum at vertex %d, unique and an image: %s, ratio of the next %.5f'%res[0],' end, maximum at vertex %d, unique and an image: %s, ratio of the next %.5f'%res[1])
        if kk==0: assert res[0][:2]==(0,True) and res[1][:2]==(3,True)
        out[kk]=res
    # weight of the connection g(t0)=l0 A_01 y0/(l0 y0)=1
    l0,y0=out['L'][0][0],out['R'][0][0]; d=lambda a,b:sum((x*y for x,y in zip(a,b)),K(0)); assert d(l0,out['R'][0][3])==d(l0,y0); say('weight of the insertion 01 = 1 (exact)')
    return out
def second():                              # term of order 1/m: nu, gamma1, sigma^2, kappa' as elements of K; derivatives with respect to s=log t
    # truncated power series in one variable up to order 2 (value, first derivative, second derivative/2)
    class J:
        def __init__(s,a,b=0,c=0): s.a,s.b,s.c=k(a),k(b),k(c)
        def __add__(s,o): o=j(o); return J(s.a+o.a,s.b+o.b,s.c+o.c)
        __radd__=__add__
        def __sub__(s,o): o=j(o); return J(s.a-o.a,s.b-o.b,s.c-o.c)
        def __rsub__(s,o): return j(o)-s
        def __mul__(s,o): o=j(o); return J(s.a*o.a,s.a*o.b+s.b*o.a,s.a*o.c+s.b*o.b+s.c*o.a)
        __rmul__=__mul__
        def inv(s): i=s.a.inv(); b=-s.b*i*i; return J(i,b,-(s.b*b+s.c*i)*i)
        def __truediv__(s,o): return s*j(o).inv()
    def j(o): return o if isinstance(o,J) else J(o)
    T=J(t,t,t/2); one=J(1)
    B=[[[ (T if r<=s else one)/(1-T) if w[r]==a else J(0) for s in range(p)] for r in range(p)] for a in '01']
    mul=lambda X,Y:[[sum((X[i][q]*Y[q][m] for q in range(p)),J(0)) for m in range(p)] for i in range(p)]
    P=mul(B[1],mul(B[0],B[0])); q3=(1-T)*(1-T)*(1-T); tr=sum((P[i][i] for i in range(p)),J(0)); D=12*T*T/q3     # eigenvalues L, M: L+M=tr, LM=D
    P2=mul(P,P); assert sum((P2[i][i] for i in range(p)),J(0)).c==(tr*tr-2*D).c
    L=J(1)                                 # L^2-tr L+D=0 by Newton's method (L(0)=1)
    assert (1-tr.a+D.a)==K(0)
    for _ in range(3): L=L-(L*L-tr*L+D)/(2*L-tr)
    r=L*L-tr*L+D; assert r.a==0 and r.b==0 and r.c==0
    M=D/L; U=mul(B[1],B[0]); N=mul(P2,[[P[i][m]-(M if i==m else 0) for m in range(p)] for i in range(p)])
    chk=mul(P,N); assert all((chk[i][m]-L*N[i][m]).a==0 and (chk[i][m]-L*N[i][m]).b==0 and (chk[i][m]-L*N[i][m]).c==0 for i in range(p) for m in range(p))   # PN=LN: N is a multiple of the projection
    G=sum((mul(N,U)[i][i] for i in range(p)),J(0))/sum((N[i][i] for i in range(p)),J(0)); assert G.a==1
    log=lambda X:(X.b,2*X.c-X.b*X.b)       # first and second derivative of log X when X.a=1
    nu,s2=log(L); g1,g2=log(G); kap=g2-g1*s2/nu; gap=nu*g1-g1*g1-kap
    print('nu',nu.c,nu.val(),' sigma^2',s2.val(),' gamma1',g1.val(),' gamma2',g2.val(),' kappa\'',kap.val()); print('nu*gamma1-gamma1^2-kappa\' =',gap.val())
    assert nu.c[1:]!=(0,0) and nu.sign()>0 and s2.sign()>0 and gap.sign()>0 and kap.sign()>0; print('nu is irrational; the inequalities hold')
if __name__=='__main__':
    C=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'cert7.json'))); main(C); second()
    if '--controls' in sys.argv:
        import copy
        def bad(n,g):
            D=copy.deepcopy(C); g(D)
            try: main(D,lambda *a:None); print('control',n,'-> accepted')
            except AssertionError: print('control',n,'-> rejected')
        bad('one combination of L reduced by 1%',lambda D:D['L']['comb'].__setitem__(0,[*D['L']['comb'][0][:2],[[a,c*99//100] for a,c in D['L']['comb'][0][2]]]))
        bad('one combination of R reduced by 1%',lambda D:D['R']['comb'].__setitem__(0,[*D['R']['comb'][0][:2],[[a,c*99//100] for a,c in D['R']['comb'][0][2]]]))
        bad('one edge deleted',lambda D:D['L']['comb'].pop()); bad('an additional vertex enlarged by 1%',lambda D:D['R']['extra'].__setitem__(0,[c*101//100 for c in D['R']['extra'][0]]))
        bad('an additional vertex made negative',lambda D:D['R']['extra'][0].__setitem__(0,-1)); bad('one coefficient replaced by 2',lambda D:D['L']['comb'][0][2][0].__setitem__(1,2*D['L']['scale']))
    print('finished')
