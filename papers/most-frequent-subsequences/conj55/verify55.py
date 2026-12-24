# Verification of the counterexample to Conjecture 5.5. Standard library only; intervals with rational endpoints (outward rounding to multiples of 2^-K). Shares no code with the program that generated the certificate.
import json,sys
from fractions import Fraction as F
from math import isqrt
K=400; ONE=1<<K
def fl(n,d): return n//d
def ce(n,d): return -((-n)//d)
class I:                      # [lo,hi]/2^K, integer endpoints
    __slots__=('l','h')
    def __init__(s,l,h=None): s.l=l; s.h=l if h is None else h; assert s.l<=s.h
    def __add__(s,o): return I(s.l+o.l,s.h+o.h)
    def __sub__(s,o): return I(s.l-o.h,s.h-o.l)
    def __mul__(s,o):
        q=(s.l*o.l,s.l*o.h,s.h*o.l,s.h*o.h); return I(min(q)>>K, -((-max(q))>>K))
    def inv(s):
        assert s.l>0 or s.h<0; a=ONE*ONE; return I(fl(a,s.h),ce(a,s.l))
    def __truediv__(s,o): return s*o.inv()
def Q(a,b=1): return I(fl(a*ONE,b),ce(a*ONE,b))
Zero=I(0); One=I(ONE)
def fx(i): return (i.l+i.h)/2/ONE if abs(i.l+i.h)<1<<(K+900) else None
def dot(a,b):
    t=Zero
    for x,y in zip(a,b): t=t+x*y
    return t
def lt(a,b): return a.h<b.l
def main(C,quiet=False):
    say=(lambda *a:None) if quiet else print
    w='0010110110110100'; p=16; v0,v1='1011000','1101000'; S=C['S']
    assert w==w[::-1] and ''.join(reversed(v0)) in v1+v1
    Zr=[r for r in range(p) if w[r]=='0']
    # --- 1. Enclosure of x*. M(x) is A_{v0}(x) restricted to {w_r=0}. It is a positive matrix, so rho is strictly increasing. Collatz-Wielandt gives rho(M(xlo))<1<rho(M(xhi)).
    def mats(xi):
        pw=[One]; 
        for _ in range(p): pw.append(pw[-1]*xi)
        den=(One-pw[p]).inv(); q=[None]+[pw[d]*den for d in range(1,p+1)]
        B=[[q[(r-s)%p or p] for s in range(p)] for r in range(p)]
        return [[[B[r][s] if w[r]==a else Zero for s in range(p)] for r in range(p)] for a in '01']
    def mv(A,y): return [dot(r,y) for r in A]
    def vm(l,A): return [dot(l,[A[r][s] for r in range(p)]) for s in range(p)]
    def full(A,v,y):
        for c in v: y=mv(A[int(c)],y)
        return y
    y0t=[Q(t,S) if r in Zr else Zero for r,t in enumerate(C['y0'])]; assert all(y0t[r].l>0 for r in Zr)
    W=10**55; xl,xh=Q(C['xnum']*W-S,S*W),Q(C['xnum']*W+S,S*W)
    a,b=full(mats(I(xl.l)),v0,y0t),full(mats(I(xh.h)),v0,y0t)
    assert all(lt(a[r],y0t[r]) and lt(y0t[r],b[r]) for r in Zr)
    x=I(xl.l,xh.h); A=mats(x); say('1. enclosure of x* OK  T=1/x* ~',fx(One/x))
    # --- 2. Enclosure of the eigenvectors (Birkhoff contraction ratio). 
    Mr=[[None]*8 for _ in range(8)]
    for j,s in enumerate(Zr):
        c=full(A,v0,[One if t==s else Zero for t in range(p)])
        for i,r in enumerate(Zr): Mr[i][j]=c[r]
    Mt=[list(z) for z in zip(*Mr)]
    def enclose(N,y):         # N positive matrix (eigenvalue 1), y approximate -> intervals for a suitable multiple of the true eigenvector
        assert all(e.l>0 for r in N for e in r)
        D=max(F(N[i][j].h*N[k][l].h,N[i][l].l*N[k][j].l) for i in range(8) for j in range(8) for k in range(8) for l in range(8))
        sq=F(isqrt(int(D*10**12))+1,10**6); k=(sq-1)/(sq+1); assert k<1        # tanh(log(D)/4)
        z=[dot(r,y) for r in N]; hi=max(F(z[i].h,y[i].l) for i in range(8)); lo=min(F(z[i].l,y[i].h) for i in range(8)); e=hi/lo-1; assert e*2<1-k
        eps=2*e/(1-k)         # exp(log(1+e)/(1-k))-1 <= 2e/(1-k)  (if e/(1-k)<=1/2)
        E=I(ONE,ONE+ce(eps.numerator*ONE,eps.denominator)); return [t*E for t in y],eps
    l1r=[Q(C['l1'][r],S) for r in Zr]
    ye,e1=enclose(Mr,[y0t[r] for r in Zr]); l0e,e2=enclose(Mt,[Q(C['l0'][r],S) for r in Zr])
    N1=[[None]*8 for _ in range(8)]
    for j,s in enumerate(Zr):
        c=full(A,v1,[One if t==s else Zero for t in range(p)])
        for i,r in enumerate(Zr): N1[i][j]=c[r]
    l1e,e3=enclose([list(z) for z in zip(*N1)],l1r)     # rho(A_{v1})=1 by the palindromic symmetry (see the paper)
    c=One/dot(l0e,ye); l0e=[t*c for t in l0e]; say('2. relative error of the eigenvectors',float(max(e1,e2,e3)))
    y0=[Zero]*p; 
    for i,r in enumerate(Zr): y0[r]=ye[i]
    def cyc(v,le):            # l_i = l_{i+1} A_{v_i}. Extend l_0 to 16 coordinates (l_0 = l_0 A_{v})
        l=[Zero]*p
        for i,r in enumerate(Zr): l[r]=le[i]
        L=[None]*7
        for i in range(6,0,-1): l=vm(l,A[int(v[i])]); L[i]=l
        L[0]=vm(l,A[int(v[0])]); 
        for i in range(6,0,-1): L[i]=vm(L[(i+1)%7],A[int(v[i])])
        return L
    L1,L0=cyc(v1,l1e),cyc(v0,l0e); g=Q(*C['G'])
    # --- 3. Dual certificate: except on the cycle edges, d A_a <= sum c_j d_j with sum c_j <= theta < 1
    V=L1+[[g*t for t in l] for l in L0]+[[Q(t,2**40) for t in d] for d in C['extra']]
    assert all(t.l>=0 for d in V for t in d) and all(t.l>0 for t in V[0])
    skip=set()
    for k,v in enumerate((v1,v0)):
        for i in range(7): skip.add((7*k+(i+1)%7,int(v[i])))
    need={(i,a) for i in range(len(V)) for a in (0,1)}-skip; th=F(0)
    for i,a,c in C['comb']:
        need.discard((i,a)); assert (i,a) not in skip and all(t>=0 for _,t in c); s=sum(t for _,t in c); th=max(th,F(s,2**40)); lhs=vm(V[i],A[a])
        for s_ in range(p): assert lhs[s_].h<=sum((Q(t,2**40)*V[j][s_]).l for j,t in c),(i,a,s_)
    assert not need and th<1; say('3. certificate OK  functionals',len(V),' coefficient sums off the cycles <=',float(th))
    H=lambda z:max(dot(d,z).h for d in V)              # upper bound for sup_u max_i l1_i A_u z
    # --- 4. s*, and the nodes that leave the paths 0 v0^r v1^oo
    e0=[Zero]*(p-1)+[One]; z0=mv(A[0],e0); S0=dot(L0[0],z0); g01=dot(L1[0],y0); s=g01*S0; say('4. s* =',fx(s))
    slack=[]
    def off(z,where):
        h=H(z); assert h<s.l,(where,h/s.l); slack.append((1-F(h,s.l),where))
    def bound(z,y):           # least 1+e with z <= (1+e) y (rounded up)
        return max(F(z[r].h,y[r].l) for r in Zr)
    sc=lambda y,f:[t*Q(f.numerator,f.denominator) if t.h else t for t in y]
    off(mv(A[1],e0),'1')
    R0=4; J0=4
    # Upper bounds for A_{v1}^j A_{v0}^r z0. Starting vectors: P_r for r<R0, and (1+e)S0 y0, which covers all r>=R0
    starts=[]; z=z0
    for r in range(R0): starts.append((z,'r=%d'%r)); z=full(A,v0,z)
    Sy=[S0*t for t in y0]; f=bound(z,Sy); starts.append((sc(Sy,f),'r>=%d'%R0)); say('   r>=%d inflation 1+e: e='%R0,float(f-1))
    y1s=[Q(C['l0'][15-r],S) for r in Zr]               # Palindromic symmetry: at some phase the right eigenvector of A_{v1} is proportional to the reversal of l0. The approximation is made by iteration
    t=[Zero]*p
    for i,r in enumerate(Zr): t[r]=y1s[i]
    for _ in range(60): t=full(A,v1,[I((q.l+q.h)//2) for q in t]); 
    y1e,e4=enclose(N1,[I((t[r].l+t[r].h)//2) for r in Zr]); yv1=[Zero]*p
    for i,r in enumerate(Zr): yv1[r]=y1e[i]
    for z,name in starts:
        # Path of v0: at phase i the letter on the path is v0[i], the other letter leaves it. Exception: at i=1 the other letter '1' is the switch to v1
        t=z
        for i in range(7):
            if i!=1: off(mv(A[1-int(v0[i])],t),name+' v0 phase %d'%i)
            t=mv(A[int(v0[i])],t)
        # Path of v1: phase 0 has the letter 1, as for v0. For j=0 take i>=2 (at i=1 the other letter is on the path of v0), for j>=1 all phases
        t=z
        for j in range(J0+1):
            if j==J0:         # from here on use an upper bound Y with A_{v1} Y <= Y, which covers A_{v1}^j z for all larger j
                t=sc(yv1,bound(t,yv1))
            for i in range(7):
                if j>0 or i>=2: off(mv(A[1-int(v1[i])],t),name+' j%s%d v1 phase %d'%('>=' if j==J0 else '=',j,i))
                t=mv(A[int(v1[i])],t)
    m=min(slack); say('   nodes off the paths checked:',len(slack),' smallest margin',float(m[0]),m[1])
    # --- 5. a_r = l1_0 A_{v0}^r z0 < s* (for all r)
    dl=[Sy[r]-z0[r] for r in Zr]; R=[[Mr[i][j]-ye[i]*l0e[j] for j in range(8)] for i in range(8)]   # l0·dl=0, hence R^r dl = M^r dl
    U=[[Q(C['U'][i][j],S) for j in range(8)] for i in range(8)]
    def solve(Mx,B):          # interval Gaussian elimination (Mx X = B)
        n=8; G=[list(Mx[i])+list(B[i]) for i in range(n)]
        for c in range(n):
            q=max((i for i in range(c,n)),key=lambda i:min(abs(G[i][c].l),abs(G[i][c].h)) if G[i][c].l*G[i][c].h>0 else -1); G[c],G[q]=G[q],G[c]
            iv=G[c][c].inv(); G[c]=[t*iv for t in G[c]]
            for i in range(n):
                if i!=c: f_=G[i][c]; G[i]=[a_-f_*b_ for a_,b_ in zip(G[i],G[c])]
        return [r[n:] for r in G]
    RU=[[dot(R[i],[U[k][j] for k in range(8)]) for j in range(8)] for i in range(8)]
    N=solve(U,RU); cc=[r[0] for r in solve(U,[[t] for t in dl])]; row=[dot([L1[0][r] for r in Zr],[U[k][j] for k in range(8)]) for j in range(8)]
    sg=1 if row[0].l>0 else -1; mag=lambda i:max(abs(i.l),abs(i.h))
    vals=[]; c=cc; ok=None
    for r in range(0,40):
        a_r=dot(row,c); assert a_r.l>0,('a_r',r); vals.append(fx(a_r)/fx(s))
        c1=I(c[0].l*sg,c[0].h*sg) if sg>0 else I(-c[0].h,-c[0].l)
        if c1.l>0:            # is the cone |c_i| <= gam_i c_1 invariant under N, with row·c>0 on it?
            gam=[F(mag(c[i]),c1.l)+F(1,10**30) for i in range(1,8)]
            low=F(N[0][0].l if N[0][0].l>0 else 0,ONE)-sum(F(mag(N[0][j+1]),ONE)*gam[j] for j in range(7))
            inv=all(F(mag(N[i][0]),ONE)+sum(F(mag(N[i][j+1]),ONE)*gam[j] for j in range(7))<=gam[i-1]*low for i in range(1,8))
            pos=F(min(abs(row[0].l),abs(row[0].h)),ONE)-sum(F(mag(row[j+1]),ONE)*gam[j] for j in range(7))>0
            if low>0 and inv and pos: ok=r; break
        c=[dot(N[i],c) for i in range(8)]
    assert ok is not None; say('5. a_r < s*: r<=%d directly, r>=%d by an invariant cone.  (s*-a_r)/s* ='%(ok,ok),['%.4e'%t for t in vals])
    return True
if __name__=="__main__": main(json.load(open('cert55.json'))); print('ALL OK')
