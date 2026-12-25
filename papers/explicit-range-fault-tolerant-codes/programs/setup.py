"""Definitions for the four kinds DET:LD, ERR:LD, DET:IC, ERR:IC: the number F(d,n), the graph H on the detectors 0..s-1, the parameters of the proof."""
PAR={'DET:LD':(3,lambda d:d+2),'ERR:LD':(3,lambda d:d+1),'DET:IC':(18,lambda d:6*d+7),'ERR:IC':(15,lambda d:5*d+3)}
LOSS={'DET:LD':1,'ERR:LD':2,'DET:IC':3,'ERR:IC':3}                    # d-LOSS: the smallest g(u) in the regular part
UNIT={'DET:LD':3,'ERR:LD':3,'DET:IC':9,'ERR:IC':15}
FORB={'DET:LD':4,'ERR:LD':4,'DET:IC':7,'ERR:IC':7}
# regular block length m, bound D for the block lengths, r0, d0, C
MAIN={'DET:LD':(123,138,3,829,269),'ERR:LD':(123,138,3,830,267),'DET:IC':(252,278,4,1672,543),'ERR:IC':(210,239,4,1438,465)}
ALT={'DET:LD':(177,191,3,1153,375),'ERR:LD':(177,191,3,1154,373),'DET:IC':(288,323,4,1948,633),'ERR:IC':(240,269,4,1624,525)}
def order(k,d,main):
    """order t and defect D.  main: t any number, defect fixed.  alternative: t odd, defect D or D+1 such that t=2*defect-1 mod 4"""
    m,D,r0,_,_=(MAIN if main else ALT)[k];t=(d-LOSS[k]-r0)//3
    if main:return t,D
    t-=t%2==0;return t,D if (t-2*D+1)%4==0 else D+1
def F(k,d,n):
    """F(d,n) and the slack q*s-p*n"""
    p,q=PAR[k];q=q(d);s=-(-p*n//q);e=q*s-p*n
    if k=='DET:LD':s+=s%2==1 and e<=1
    if k=='DET:IC':s+=e==1
    if k=='ERR:IC':s+=e in(1,3)
    return s,q*s-p*n
def graph(k,d,s,delta):
    """edges of H, and the special pairs (traces with two elements)"""
    if k=='DET:LD':
        return ([(i,i+1) for i in range(0,s-1,2)],[]) if s%2==0 else ([(i,i+1) for i in range(4)]+[(i,i+1) for i in range(5,s-1,2)],[(0,4)])
    if k=='ERR:LD':return [(i,(i+1)%s) for i in range(s)],[]
    if k=='DET:IC':
        e=((delta-3*(s%2))//2)%3;h=(s+e)//3;assert 3*h==s+e
        E=[];c=[];mid=[];p=0
        for i in range(h):
            c.append(p+1);E.append((p,p+1));p+=2
            if i in(0,2)[:e]:mid.append(None)
            else:mid.append(p);p+=1
        for i in range(h):
            j=c[(i+1)%h];E+=[(c[i],j)] if mid[i] is None else [(c[i],mid[i]),(mid[i],j)]
        M=[m for m in mid if m is not None]
        if len(M)%2:M=M[1:]
        i=0;P=[]
        if len(M)%4==2:P=[(M[0],M[2]),(M[1],M[4]),(M[3],M[5])];i=6
        while i<len(M):P+=[(M[i],M[i+2]),(M[i+1],M[i+3])];i+=4
        assert p==s;return E,P
    e=((delta-5*(delta%2))//2)%5;h=2*(s+e)//5;assert 5*h==2*(s+e) and h%2==0
    w=h//2;E=[];p=0;a=[];b=[];ma=[]
    for i in range(w):
        a.append(p);b.append(p+1);p+=2
        if i%2==0 and i//2<e:E.append((a[i],b[i]))
        else:E+=[(a[i],p),(p,b[i])];p+=1
        ma.append(p);p+=2
    for i in range(w):
        j=(i+1)%w;E+=[(a[i],ma[i]),(ma[i],a[j]),(b[i],ma[i]+1),(ma[i]+1,b[j])]
    assert p==s;return E,[]
def detectors(k,d,s,delta):
    """H, special pairs, forbidden pairs, g"""
    H,P=graph(k,d,s,delta);nb=[set() for _ in range(s)]
    for a,b in H:nb[a].add(b);nb[b].add(a)
    forb=[set(nb[u]).union(*[nb[v] for v in nb[u]])-{u} for u in range(s)];g=[d-len(x) for x in nb]
    for a,b in P:
        assert b not in forb[a];g[a]-=1;g[b]-=1;forb[a].add(b);forb[b].add(a)
    return H,P,forb,g
def blocks(k,s,m):
    b,e=divmod(s,m);u=UNIT[k];size=[m]*b;size[0]+=e%u
    for i in range(e//u):size[i%b]+=u
    return size
