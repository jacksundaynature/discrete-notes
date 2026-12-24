# Period 16: for a chain i -> j (words ua v_i^r c v_j^s ub) check with outward-rounded rational intervals, standard library only:
#  (F1) a dual certificate: all products are bounded, non-cycle edges have coefficient sum <= theta < 1
#  (F2) every word that leaves the tree of prefixes of ua v_i^r c v_j^oo (r>=0) stays below the chain value s, with all continuations
#  (F3) a_r = value of ua v_i^r c is < s for every r (or: > s for some r)
# "start" is this statement for alpha_j; "end" is the same statement for beta_i, obtained with transposed matrices and reversed words.
import json,os,sys,copy
from fractions import Fraction as F
K=640; O=1<<K
class I:
    __slots__=('l','h')
    def __init__(s,l,h=None): s.l=l; s.h=l if h is None else h; assert s.l<=s.h
    def __add__(s,o): return I(s.l+o.l,s.h+o.h)
    def __sub__(s,o): return I(s.l-o.h,s.h-o.l)
    def __mul__(s,o):
        if s.l>=0 and o.l>=0: return I(s.l*o.l>>K,-(-(s.h*o.h)>>K))
        q=(s.l*o.l,s.l*o.h,s.h*o.l,s.h*o.h); return I(min(q)>>K,-((-max(q))>>K))
    def inv(s): assert s.l>0; return I(O*O//s.h,-(-O*O//s.l))
    def mag(s): return max(abs(s.l),abs(s.h))          # upper bound of |x|, scaled by 2^K
Z=I(0); one=I(O)
def Q(a,b=1): return I(a*O//b,-(-a*O//b))
def dot(a,b): return sum((x*y for x,y in zip(a,b) if (x.l or x.h) and (y.l or y.h)),Z)
def tr(A): return [list(r) for r in zip(*A)]
sc=lambda c,z:[c*x for x in z]; mid=lambda z:[I((c.l+c.h)//2) for c in z]
class Mats:                                            # matrices of the two letters; col: A z, row: z A
    def __init__(s,A): s.A=A; s.B=[tr(m) for m in A]
    def col(s,a,z): return [dot(R,z) for R in s.A[a]]
    def row(s,a,z): return [dot(R,z) for R in s.B[a]]
    def word(s,u,z):
        for c in u: z=s.col(int(c),z)
        return z
    def rword(s,u,z):
        for c in reversed(u): z=s.row(int(c),z)
        return z
    def T(s): m=Mats.__new__(Mats); m.A,m.B=s.B,s.A; return m
def mats(w,T):
    p=len(w); d=(one-T).inv(); e=T*d; return Mats([[[(e if r<=s else d) if w[r]==a else Z for s in range(p)] for r in range(p)] for a in '01'])
def normal(z): m=max(c.l for c in z); return [I(c.l*O//m) for c in mid(z)]
def eig(M,w,v,left):                                   # encloses the Perron vector (eigenvalue 1); contraction in Hilbert's metric on the positions of the last letter
    p=len(w); last=[i for i in range(p) if w[i]==v[-1]]; f=(lambda z:M.rword(v,z)) if left else (lambda z:M.word(v,z)); cut=lambda q:[c if i in last else Z for i,c in enumerate(q)]
    z=cut([one]*p)
    for _ in range(150): z=normal(cut(f(z)))
    col=[cut(f([one if i==j else Z for i in range(p)])) for j in last]; n=range(len(last)); D=F(1)
    for a in n:
        for b in n:
            for i in last:
                for j in last: assert col[a][j].l>0; D=max(D,F(col[a][i].h*col[b][j].h,col[a][j].l*col[b][i].l))
    q=cut(f(z)); d0=max(F(q[i].h*z[j].h,z[i].l*q[j].l) for i in last for j in last)-1; tau=(D-1)/(D+1); eps=2*d0/(1-tau); assert 0<=eps<F(1,2**400)
    E=I(O,O-(-eps.numerator*O//eps.denominator)); z=[E*c for c in z]; return f(z) if left else z
rot=lambda a,b:len(a)==len(b) and a in b+b
def symmetric(w,vs):                                   # an operation that keeps counts, fixes the class of w and exchanges the cycles: the two Perron roots agree as functions of t
    co=lambda u:u.translate(str.maketrans('01','10')); return any(rot(g(w),w) and rot(g(vs[0]),vs[1]) for g in (co,lambda u:u[::-1],lambda u:co(u)[::-1]))
def root(w,v,T0):                                      # 1 is the Perron root of v at some t in the returned interval (Collatz-Wielandt, monotone in t)
    p=len(w); last=[i for i in range(p) if w[i]==v[-1]]; c=int(T0)<<(K-500); r=O>>470
    for t,up in ((c-r,False),(c+r,True)):
        M=mats(w,I(t)); z=[one if i in last else Z for i in range(p)]
        for _ in range(150): z=normal(M.word(v,z))
        q=M.word(v,z); assert all((q[i].l>z[i].h) if up else (q[i].h<z[i].l) for i in last),'root bracket'
    return I(c-r,c+r)
def common(a,b):
    n=0
    while n<min(len(a),len(b)) and a[n]==b[n]: n+=1
    return n
def side(M,z0,ua,vi,c,vj,li,yi,lj,yj,modes,cert,g,R0=5,J0=5):
    p=len(z0)
    # ---- (F1)
    V=[];ex=set()
    for word,z,s in ((vj[::-1],lj,one),(vi[::-1],li,g)):
        z=sc(s,z)
        for ch in word: ex.add((len(V),int(ch))); V.append(z); z=M.row(int(ch),z)
    V+=[[Q(x,2**50) for x in u] for u in cert['extra']]; assert all(x.l>=0 for v in V for x in v) and all(any(v[r].l>0 for v in V) for r in range(p)),'sign'
    need={(i,a) for i in range(len(V)) for a in (0,1)}-ex; th=0
    for i,a,co in cert['comb']:
        assert (i,a) in need,'edge'; need.discard((i,a)); assert all(x>=0 for _,x in co),'coefficient sign'; tot=sum(x for _,x in co); assert tot<2**50,'coefficient sum'; th=max(th,tot); lhs=M.row(a,V[i])
        for r in range(p): assert lhs[r].h<=sum((Q(x,2**50)*V[j][r]).l for j,x in co),'domination'
    assert not need,'missing edge'
    H=lambda z:max(dot(d,z).h for d in V)
    # ---- (F2)
    f=M.rword(c,lj); z=M.word(ua,z0); S=dot(li,z); s=dot(f,yi)*S; assert s.l>0; Zr=[z]
    for r in range(R0+1): Zr.append(M.word(vi,Zr[-1]))
    def cover(z,y):                                    # y*(1+e) >= z, rounded up
        m=F(0)
        for a,b in zip(z,y):
            if a.h: assert b.l>0,'support'; m=max(m,F(a.h,b.l))
        return sc(I(-(-m.numerator*O//m.denominator)),y)
    inf=c+vj*(J0+40); far=vi*(len(inf)//len(vi)+2); n0=common(inf,far); assert n0<R0*len(vi) and n0<len(c)+J0*len(vj),'R0,J0 too small'
    for q in range(1,n0//len(vi)+2): assert common(inf,vi*q+inf)<len(c)+J0*len(vj),'J0 too small'
    on=lambda u:any((ua+vi*r+c+vj*(len(u)//len(vj)+2)).startswith(u) for r in range(len(u)//len(vi)+2))
    cnt=0; best=None
    def test(u,z):
        nonlocal cnt,best
        assert on(u)
        for a in '01':
            if on(u+a): continue
            h=H(M.col(int(a),z)); assert h<s.l,('exit',u+a); cnt+=1; m=1-h/s.l; best=m if best is None else min(best,m)
    z=z0
    for n,a in enumerate(ua): test(ua[:n],z); z=M.col(int(a),z)
    for r in range(R0+1):                              # r=R0 stands for all r>=R0
        z=start=Zr[r] if r<R0 else cover(Zr[r],yi); u=ua+vi*r
        for a in vi: test(u,z); u+=a; z=M.col(int(a),z)
        z=start; u=ua+vi*r
        for a in c: test(u,z); u+=a; z=M.col(int(a),z)
        for q in range(J0+1):                          # q=J0 stands for all q>=J0
            if q==J0: z=cover(z,yj)
            for a in vj: test(u,z); u+=a; z=M.col(int(a),z)
    # ---- (F3)  delta_r = s - f z_r = f d_r, d_r = S y_i - z_r, d_{r+1} = P d_r
    d=[S*y-z for y,z in zip(yi,Zr[0])]; sign=[]; neg=None
    fl=[dot(f,yi)*l-x for l,x in zip(li,f)]            # delta_r = fl z_r as well
    if modes is None:
        for r in range(40):
            v=dot(f,d)
            if v.h<0: neg=(r,float(F(v.h,s.l))); break
            d=M.word(vi,d)
        assert neg,'no negative deficit'; return th,cnt,best,('above',)+neg
    B=2**420; ms=[([Q(x,B) for x in a],[Q(x,B) for x in b],Q(m,B)) for a,b,m in modes]; q=9
    P=[M.word(vi*q,[one if i==j else Z for i in range(p)]) for j in range(p)]       # columns of P^q
    mu=[m*m*m*m*m*m*m*m*m for _,_,m in ms]; lead=range(len(ms))
    # W = P^q - y_i l_i - sum mu_m y_m l_m.  l_i d_r = 0, so the first term does not act on d_r
    W=[[P[j][i]-yi[i]*li[j]-sum((mu[m]*ms[m][0][i]*ms[m][1][j] for m in lead),Z) for j in range(p)] for i in range(p)]
    up=lambda x:F(x,O); n1=lambda v:sum((up(x.mag()) for x in v),F(0)); ni=lambda v:up(max(x.mag() for x in v))
    om=max(n1(r) for r in W); tau=[ni([dot(r,ms[m][0]) for r in W]) for m in lead]; eta=[[ (up((dot(ms[m][1],ms[k][0])-(one if m==k else Z)).mag())) for k in lead] for m in lead]
    nl=[n1(ms[m][1]) for m in lead]; ny=[ni(ms[m][0]) for m in lead]; fy=[dot(f,ms[m][0]) for m in lead]; nf=n1(f); low=lambda x:F(min(abs(x.l),abs(x.h)) if x.l*x.h>0 else 0,O); rd=lambda x:F(-(-x.numerator*2**200//x.denominator),2**200)
    run=0; vals=[]
    for r in range(80):
        v=dot(f,d)
        if v.h<0: return th,cnt,best,('above',r,float(F(v.h,s.l)))
        assert v.l>0,('sign undecided',r); vals.append(float(F(v.l,s.h)))
        co=[dot(m[1],d) for m in ms]; good=False
        if low(co[0])>0:
            sg=1 if co[0].l>0 else -1; c0=low(co[0]); e=[d[i]-sum((co[m]*ms[m][0][i] for m in lead),Z) for i in range(p)]
            gm=[F(1)]+[rd(up(co[m].mag())/c0) for m in lead[1:]]; ge=rd(ni(e)/c0)+F(1,2**300)
            Hh=sum(gm[m]*tau[m] for m in lead)+om*ge; dv=[sum(up(mu[n].mag())*gm[n]*eta[m][n] for n in lead)+nl[m]*Hh for m in lead]; lo=low(mu[0])-dv[0]
            inv=mu[0].l>0 and lo>0 and all(up(mu[m].mag())*gm[m]+dv[m]<=gm[m]*lo for m in lead[1:]) and sum(dv[m]*ny[m] for m in lead)+Hh<=ge*lo
            pos=(fy[0].l>0)==(sg>0) and low(fy[0])>sum(gm[m]*up(fy[m].mag()) for m in lead[1:])+nf*ge; good=inv and pos
        run=run+1 if good else 0
        if run==q: return th,cnt,best,('below',r,vals[:3])   # q consecutive indices lie in an invariant cone on which f>0
        d=M.word(vi,d)
    raise AssertionError('no cone')
def main(C,say=print,only=None):
    res=[]
    for ci,cl in enumerate(C['classes']):
        if only is not None and ci not in only: continue
        w,vs=cl['w'],cl['vs']; p=len(w); assert symmetric(w,vs) and not rot(vs[0],vs[1]) and all(v[-1]=='1' for v in vs)
        T=root(w,vs[0],cl['T']); M=mats(w,T); Y={};L={}
        for v in vs: y=eig(M,w,v,False); Y[v]=sc(sum(y,Z).inv(),y); l=eig(M,w,v,True); L[v]=sc(dot(l,Y[v]).inv(),l)
        for D in cl['dirs']:
            i,c,j=D['i'],D['c'],D['j']; g=Q(D['g'],10**12); mo=lambda v,t:None if cl['modes'][v] is None else [((b,a,m) if t else (a,b,m)) for a,b,m in cl['modes'][v]]
            for S in D['shifts']:
                k=S['k']; e=[one if r==(k-1)%p else Z for r in range(p)]; b=[T if k and r+1>k else one for r in range(p)]
                A=side(M,e,S['ua'],i,c,j,L[i],Y[i],L[j],Y[j],mo(i,False),D['start'],g)
                B=side(M.T(),b,S['ub'][::-1],j[::-1],c[::-1],i[::-1],Y[j],L[j],Y[i],L[i],mo(j,True),D['end'],g)
                kind='FAILS for all large m' if A[3][0]==B[3][0]=='below' else 'suprema attained' if A[3][0]==B[3][0]=='above' else 'mixed'; res.append((w[k:]+w[:k],kind))
                for n,R in (('start',A),('end  ',B)): say(w,'k=%2d'%k,w[k:]+w[:k],n,'theta %.7f exits %d margin %.5f'%(R[0]/2**50,R[1],R[2]),R[3])
                say('   ',w[k:]+w[:k],kind)
    return res
if __name__=='__main__':
    C=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'cert16.json'))); R=main(C); bad=[x for x,k in R if k.startswith('FAILS')]; print('FAILS:',len(bad),bad); print('attained:',[x for x,k in R if k=='suprema attained'])
