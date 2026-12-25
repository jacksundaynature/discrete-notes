"""RED:LD for all n >= d(d+1)/2: detectors form (nearly) a d-regular graph Q; the edges outside H are subdivided by the other vertices."""
import sys
sys.path.insert(0,'programs')
from F import F
from construct import valid,HH
def pieces(n,E):
    p=list(range(n))
    def f(x):
        while p[x]!=x:p[x]=p[p[x]];x=p[x]
        return x
    for a,b in E:p[f(a)]=f(b)
    return sum(f(x)==x for x in range(n))
def block(c,lo,hi,s):return [(c,i%s) for i in range(lo,hi+1) if i%s!=c]
def pairup(L):
    assert len(L)%2==0;return list(zip(L[::2],L[1::2]))
def cubicQ(s):                                   # prism, or K4 for s=4
    if s==4:return [(i,j) for i in range(4) for j in range(i)]
    m=s//2;return [(i,(i+1)%m) for i in range(m)]+[(m+i,m+(i+1)%m) for i in range(m)]+[(i,m+i) for i in range(m)]
def QH(d,s,D):
    """Q, H, triple (or None); D = slack"""
    h=d//2
    if d==3 and s%2==0:
        if D==0:return cubicQ(s),([(0,1),(2,3)] if s==4 else [(i,s//2+i) for i in range(s//2)]),None
        if s==6:
            return cubicQ(6),([(0,1),(0,2),(0,3),(4,5)] if D==2 else [(0,1),(0,2),(1,2),(0,3),(4,5)]),None
        K=[(0,1),(0,2),(0,3)]+([(1,2)] if D==4 else [])
        if s==4:return cubicQ(4),K,None
        q=[(a+4,b+4) for a,b in cubicQ(s-4)];M=[(4,5),(6,7)] if s==8 else [(4+i,4+(s-4)//2+i) for i in range((s-4)//2)]
        return cubicQ(4)+q,K+M,None
    Q=[(i,(i+j)%s) for i in range(s) for j in range(1,h+1)];P=None
    def p3():                                    # path -1,0,h and a perfect matching of the rest
        a=list(range(1,h));b=list(range(h+1,s-1));X=[(0,s-1),(0,h)]
        if h%2==0:X.append((a.pop(),b.pop(0)))
        return X+pairup(a)+pairup(b)
    def star(lo,hi,ex=()):return block(0,lo,hi,s)+list(ex)+pairup([i for i in range(hi+1,s+lo)])
    if d%2 and s%2:
        t=(s-1)//2;P=(0,t,s-1);C=[i*t%s for i in range(s)];assert C[2]==s-1;Q+=pairup(C[3:])
        return Q,(p3() if D==2 else star(-(D//2),D//2)),P
    if d%2:Q+=[(i,i+s//2) for i in range(s//2)]
    if D==0:H=pairup(list(range(s)))
    elif D==1:H=p3()
    elif D+1<=2*h:m=D+1;H=star(-(m//2),m-m//2)
    elif d%2==0 and D==d+2:H=[(0,1),(1,2),(0,2),(3,4),(4,5),(3,5)] if d==4 else star(1-h,h,[(1,2),(s-1,s-2)])
    else:                                        # star and one or two edges between leaves
        m=D-1 if D<=d else D-3;H=star(-(m//2),m-m//2,[(1,2)]+([(s-1,s-2)] if D>d else []))
    return Q,H,None
def red(d,n,s=None):
    s=s or F('RED',d,n)+(d%2==0 and 2*n==d*(d+2));D=(d+1)*s-2*n;Q,H,P=QH(d,s,D)
    q=set(map(frozenset,Q));hh=set(map(frozenset,H));assert len(q)==len(Q) and len(hh)==len(H) and hh<=q
    T=[tuple(sorted(e)) for e in q-hh]+([P] if P else []);assert len(T)==n-s,(d,n,s,D,len(T))
    R=HH([d-len(a) for a in T],s);assert R is not None
    return s,H+R+[(u,s+i) for i,a in enumerate(T) for u in a]
if __name__=='__main__':
    c=bad=less=x=con=0;why=[];d0,d1,span=map(int,sys.argv[1:4])
    for d in range(d0,d1+1):
        for n in range(d*(d+1)//2+(d%2==0),d*(d+1)//2+span+1):
            if n*d%2:continue
            c+=1;x+=d%2==0 and 2*n==d*(d+2)
            try:s,E=red(d,n)
            except AssertionError as e:bad+=1;why.append((d,n,str(e)));continue
            if not valid('RED',d,n,s,E):bad+=1;why.append((d,n,s,'invalid'))
            con+=pieces(n,E)==1
            less+=valid('RED',d,n,s-1,E)
    print('RED d',d0,'-',d1,'n up to d(d+1)/2 +',span,': cases',c,'(n = d(d+2)/2:',x,') connected',con,'bad',bad,why[:12],'; valid with one detector less',less)
    sys.exit(bool(bad or less))
