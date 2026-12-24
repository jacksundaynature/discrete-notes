"""Section 7, and the ranks of Section 8. c_m(d), d=b+2m, from D_1,D_2 against: the sum over A_{b,m}; the sum over the Motzkin paths; the
bijection of Lemma 7.2, path by path; the insertion of Lemma 7.3, choice by choice; the sequences of the k_N in Section 8. (b is called D here.)
Controls: level steps with the weight 1; nu without the first b letters."""
import itertools
from collections import Counter
def add(a,b): return Counter({k:v for k,v in (a+b).items() if v})
def Dop(m,d):
    g=Counter({(d,0,0):1})
    for _ in range(m):
        f=Counter()
        for (i,j,a),v in g.items():
            for s in range(i): f[i-1-s,j+s,a]+=v
        g=Counter()
        for (i,j,a),v in f.items():
            for s in range(j): g[i+s,j-1-s,a+s]+=v
    r=Counter()
    for (i,j,a),v in g.items(): r[a]+=v
    return +r
def words(D,m):
    d=D+2*m
    for A in itertools.combinations(range(d),D):
        rest=[x for x in range(d) if x not in A]
        for y in itertools.permutations(rest):
            if all((y[i]<y[i+1])==(i%2==0) for i in range(2*m-1)): yield tuple(A)+y
def pat(w,D,up=True,skip=False):
    "2-13 (up) or 2-31 at the pairs (i,i+1) after the place D; skip: the first D letters are not counted"
    s=0
    for i in range(D,len(w)-1):
        a,b=(w[i],w[i+1]) if up else (w[i+1],w[i])
        if a<b: s+=sum(1 for k in range(D if skip else 0,i) if a<w[k]<b)
    return s
def motz(D,m,bad=0):
    st={(0,0):Counter({0:1})}                   # (height, level steps used)
    for _ in range(D+2*m):
        n={}
        def put(k,f): n[k]=n.get(k,Counter())+f
        for (h,l),f in st.items():
            put((h+1,l),f)
            if l<D: put((h,l+1),Counter({a+(h if not bad else 0):v for a,v in f.items()}))
            if h: put((h-1,l),sum((Counter({a+i+j:v for a,v in f.items()}) for i in range(h) for j in range(h)),Counter()))
        st=n
    return +st.get((0,D),Counter())
def perm(r):
    w=[]
    for a in r: w=[x+(x>=a) for x in w]+[a]
    return tuple(w)
def back(D,m):
    "backward paths: i_D in 0..D; D_2 (down, t^s), D_1 (up), ...; end i_d=d"
    P=[((i,),0) for i in range(D+1)]
    for N in range(D,D+2*m): P=[(r+(k,),x+(r[-1]-k if (N-D)%2==0 else 0)) for r,x in P for k in (range(r[-1]+1) if (N-D)%2==0 else range(r[-1]+1,N+2))]
    return [(r,x) for r,x in P if r[-1]==D+2*m]
def norm(w,D): return tuple(sorted(w[:D]))+tuple(w[D:])
def insert(D,m):
    out=[]; d=D+2*m
    def go(v,first,bl,x,cl):
        h=len(bl)-cl
        if v==d:
            if len(first)==D and (cl and len(bl)==1 or not bl): out.append((tuple(first)+(bl[0] if bl else ()),x))
            return
        if len(first)<D: go(v+1,first+[v],bl,x+h,cl)
        for pos in range(h+1): go(v+1,first,bl[:pos]+[(v,)]+bl[pos:],x+h-pos,cl)
        for i in range(h):
            if i+1<len(bl): go(v+1,first,bl[:i]+[bl[i]+(v,)+bl[i+1]]+bl[i+2:],x+h-1-i,cl)
            elif not cl: go(v+1,first,bl[:i]+[bl[i]+(v,)],x+h-1-i,1)
    go(0,[],[],0,0); return out
def rule(D,m):
    st=Counter({(D,D,0):1})                      # (N,k,exponent)
    for i in range(2*m):
        n=Counter()
        for (N,k,x),v in st.items():
            for e in (range(k+1) if i%2==0 else range(N-k)): n[N+1,k-e if i%2==0 else k+1+e,x+(e if i%2 else 0)]+=v
        st=n
    r=Counter()
    for (N,k,x),v in st.items(): r[x]+=v
    return +r
if __name__ == '__main__':
    C=Counter()
    for m in range(5):
        for D in range(7): a=Dop(m,D+2*m); C['Motzkin paths',motz(D,m)==a]+=1; C['ranks of Section 8',rule(D,m)==a]+=1; C['control: level steps with weight 1',m>0 and D>0 and motz(D,m,1)==a]+=1 if m and D else 0
    for m in range(4):
        for D in range(5 if m<3 else 3):
            W=list(words(D,m)); a=Dop(m,D+2*m); C['sum over A_{b,m}',Counter(pat(w,D) for w in W)==a]+=1
            if m>1 and D: C['control: first letters not counted',Counter(pat(w,D,True,True) for w in W)==a]+=1
            d=D+2*m
            # the first D letters are not in the ranks: put them in increasing order
            P=[(perm(tuple(range(D))+r),x) for r,x in back(D,m)]
            img=[(norm(tuple(d-1-a for a in w[:-1]),D),x) for w,x in P]
            C['Lemma 7.2, bijection and exponent',all(w[-1]==d for w,_ in P) and sorted(w for w,_ in img)==sorted(W) and all(pat(w,D)==x for w,x in img)]+=1
            I=insert(D,m); C['Lemma 7.3, insertion and exponent',sorted(w for w,_ in I)==sorted(W) and all(pat(w,D)==x for w,x in I)]+=1
    for k in sorted(C):
        if C[k]: print(*k,C[k])
