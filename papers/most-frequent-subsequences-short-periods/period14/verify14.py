# w=00011001110011, v0=001011, v1=001101: Checks the hypotheses of Theorem D(2) for all 14 cyclic shifts. Standard library only; intervals with rational endpoints (outward rounding, denominator 2^K).
import json,os,sys,copy
from fractions import Fraction as F
K=300; O=1<<K
class I:
    __slots__=('l','h')
    def __init__(s,l,h=None): s.l=l; s.h=l if h is None else h; assert s.l<=s.h
    def __add__(s,o): return I(s.l+o.l,s.h+o.h)
    def __sub__(s,o): return I(s.l-o.h,s.h-o.l)
    def __mul__(s,o): q=(s.l*o.l,s.l*o.h,s.h*o.l,s.h*o.h); return I(min(q)>>K,-((-max(q))>>K))
    def inv(s): assert s.l>0; return I(O*O//s.h,-(-O*O//s.l))
Z=I(0); one=I(O)
def Q(a,b=1): return I(a*O//b,-(-a*O//b))
w='00011001110011'; p=14; vs=('001011','001101')
def mats(T):
    d=(one-T).inv(); e=T*d; return [[[(e if r<=s else d) if w[r]==a else Z for s in range(p)] for r in range(p)] for a in '01']
def right(A,z): return [sum((x*y for x,y in zip(R,z) if x.h and y.h),Z) for R in A]
def left(A,z): return [sum((z[r]*A[r][s] for r in range(p) if z[r].h and A[r][s].h),Z) for s in range(p)]
dot=lambda a,b:sum((x*y for x,y in zip(a,b)),Z); mid=lambda z:[I((c.l+c.h)//2) for c in z]; sc=lambda c,z:[c*x for x in z]
def word(M,u,z):
    for c in u: z=right(M[int(c)],z)
    return z
def eig(M,v,side):                     # encloses the eigenvector of eigenvalue 1 with a relative error (contraction in Hilbert's metric). M: matrices over an interval that contains t*
    f=(lambda z:word(M,v,z)) if side=='R' else (lambda z:__import__('functools').reduce(lambda q,c:left(M[int(c)],q),v[::-1],z))
    last=[i for i in range(p) if w[i]==v[-1]]; z=[one]*p
    for _ in range(130):
        z=mid(f(z)); m=max(c.l for c in z); z=[I(c.l*O//m) for c in z]
    S=last if side=='R' else list(range(p))
    # the contraction ratio is that of the positive matrix restricted to the positions in last
    zr=[z[i] if i in last else Z for i in range(p)]; 
    if side=='L':                      # on the left the coordinates in last are enough: (zP)|last depends on z|last only
        g=lambda q:[c if i in last else Z for i,c in enumerate(f(q))]
    else: g=f
    col=[g([one if i==j else Z for i in range(p)]) for j in last]; D=F(1)
    for a in range(len(last)):
        for b in range(len(last)):
            for i in last:
                for j in last: D=max(D,F(col[a][i].h*col[b][j].h,col[a][j].l*col[b][i].l))
    q=g(zr); d0=max(F(q[i].h*zr[j].h,zr[i].l*q[j].l) for i in last for j in last)-1; tau=(D-1)/(D+1); eps=2*d0/(1-tau); assert 0<=eps<F(1,10**40),float(eps)
    E=I(O,O+-(-eps.numerator*O//eps.denominator)); base=[E*c for c in zr]; return base if side=='R' else f(base)
def main(C,say=print):
    # Symmetry under reversal: the reversal of w is a cyclic shift of w, that of v0 a cyclic shift of v1. By transposition and reversal of the positions the two Perron roots agree as functions of x, so nu, sigma^2, V agree
    assert w[::-1] in w*2 and vs[0][::-1] in vs[1]*2 and all(v[-1]=='1' for v in vs)
    last=[i for i in range(p) if w[i]=='1']
    def bound(T,up):                   # comparison of rho(P(T)) with 1 (Collatz-Wielandt)
        M=mats(I(T)); z=[one if i in last else Z for i in range(p)]
        for _ in range(130): z=mid(word(M,vs[0],z)); m=max(c.l for c in z); z=[I(c.l*O//m) for c in z]
        q=word(M,vs[0],z); return all(q[i].l>=z[i].h for i in last) if up else all(q[i].h<=z[i].l for i in last)
    c=int(C['t']*2**60)<<(K-60); lo,hi=c-O//10**9,c+O//10**9; assert bound(lo,False) and bound(hi,True)
    while hi-lo>O>>170:
        m=(lo+hi)//2
        if bound(m,False): lo=m
        elif bound(m,True): hi=m
        else: break
    assert hi-lo<O>>165; T=I(lo,hi); M=mats(T); say('width of the enclosure of t* < 2^-165, t* =',T.l/O)
    Y=[eig(M,v,'R') for v in vs]; Y=[sc(sum(y,Z).inv(),y) for y in Y]; Lf=[eig(M,v,'L') for v in vs]; Lf=[sc(dot(l,y).inv(),l) for l,y in zip(Lf,Y)]     # normalization: the coordinates of y_j have sum 1, l_j y_j=1
    e=lambda k:[one if r==(k-1)%p else Z for r in range(p)]; b=lambda k:[T if k and r+1>k else one for r in range(p)]
    mx=lambda f,V:max(dot(f,v).h for v in V); up={}; put=lambda key,x:up.__setitem__(key,min(up.get(key,x),x))
    for ci,c in enumerate(C['certs']):
        side=c['side']; s=Q(c['scale'],10**9); V=[]; ex=set(); act=(lambda a,z:left(M[a],z)) if side=='L' else (lambda a,z:right(M[a],z))
        for j,v in enumerate(vs):
            z=Lf[j] if side=='L' else Y[j]; z=sc(s,z) if j else z; q=v[::-1] if side=='L' else v
            for i,ch in enumerate(q): V.append(z); ex.add((6*j+i,int(ch))); z=act(int(ch),z)
        V+=[[Q(x,2**50) for x in u] for u in c['extra']]; assert all(x.l>=0 for v in V for x in v) and any(all(x.l>0 for x in v) for v in V) or side=='R' and all(any(v[r].l>0 for v in V) for r in range(p))
        assert all(x.l>=0 for v in V for x in v)
        need={(i,a) for i in range(len(V)) for a in (0,1)}-ex; th=0
        for i,a,co_ in c['comb']:
            assert (i,a) in need; need.discard((i,a)); assert all(x>=0 for _,x in co_); tot=sum(x for _,x in co_); assert tot<2**50; th=max(th,tot); lhs=act(a,V[i])
            for r in range(p): assert lhs[r].h<=sum((Q(x,2**50)*V[j][r]).l for j,x in co_),(ci,i,a,r)
        assert not need; say('certificate',ci,side,'scale',c['scale']/1e9,'vertices',len(V),'contracting edges',len(c['comb']),'largest coefficient sum %.7f'%(th/2**50))
        inv=s.inv(); dv=lambda x:(I(x)*inv).h
        if side=='L':
            for k in range(p): x=mx(e(k),V); put(('A',0,k),x); put(('A',1,k),dv(x))
            put('G10',mx(Y[1],V)); put('G01',dv(mx(Y[0],V)))
        else:
            for k in range(p): x=mx(b(k),V); put(('B',0,k),x); put(('B',1,k),dv(x))
            put('G01',mx(Lf[1],V)); put('G10',dv(mx(Lf[0],V)))
    say('G01 <= %.6f, G10 <= %.6f'%(up['G01']/O,up['G10']/O)); lt=lambda a,b_:a.h<b_.l; U=lambda key:I(up[key]); worst=1.0
    for k in range(p):
        W=C['words'][k]; A=[dot(Lf[j],word(M,W[j],e(k))) for j in (0,1)]; B=[dot(b(k),word(M,W[2+j],Y[j])) for j in (0,1)]
        J=1 if A[1].l*B[1].l>A[0].l*B[0].l else 0; i=1-J; Gij,Gji=U('G%d%d'%(i,J)),U('G%d%d'%(J,i))
        r=[(U(('A',i,k))*U(('B',i,k)),A[J]*B[J]),(U(('A',i,k))*Gij,A[J]),(Gji*U(('B',i,k)),B[J])]; f=[x.h/y.l for x,y in r]; worst=min(worst,1-max(f))
        assert all(lt(x,y) for x,y in r),(k,f); say('k=%2d %s dominant cycle %s  ratio of C %.5f  via the other cycle: start %.5f, end %.5f'%(k,w[k:]+w[:k],vs[J],*f))
    say('ALL OK. smallest margin %.5f (rounded)'%worst)
if __name__=='__main__':
    C=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'cert14.json'))); main(C)
    if '--controls' in sys.argv:
        def bad(n,g):
            D=copy.deepcopy(C); g(D)
            try: main(D,lambda *a:None); print('control',n,'-> accepted')
            except AssertionError: print('control',n,'-> rejected')
        def cut(q,i,f): q['comb'][i][2]=[[j,int(c*f)] for j,c in q['comb'][i][2]]
        bad('t shifted by 1e-6',lambda D:D.__setitem__('t',D['t']+1e-6)); bad('one combination of L reduced by 1%',lambda D:cut(D['certs'][0],0,.99)); bad('one combination of R reduced by 1%',lambda D:cut(D['certs'][3],0,.99))
        bad('one edge deleted',lambda D:D['certs'][1]['comb'].pop()); bad('scale 1% smaller',lambda D:D['certs'][0].__setitem__('scale',int(.99*D['certs'][0]['scale'])))
        bad('two certificates removed (weaker upper bounds)',lambda D:D.__setitem__('certs',D['certs'][:1]+D['certs'][3:])); bad('words for the lower bounds replaced',lambda D:D.__setitem__('words',[['0','0','1','1']]*14))
