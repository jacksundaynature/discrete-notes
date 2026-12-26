"""Independent verifier: works on permutations (not 0-1 words), shares no code with search.cpp.
 A upper bounds + controls, B exhaustive lower bounds, C charging lemma on random valid networks."""
import random, sys
if not __debug__: sys.exit("The checks are assertions; run Python without -O and without PYTHONOPTIMIZE.")
def cls(n,d,kind):
    S={tuple(range(n))}
    for i in range(n):
        for j in range(n):
            if 0<abs(i-j)<=d:
                p=list(range(n))
                if kind=='D': p.insert(j,p.pop(i))
                else: p[i],p[j]=p[j],p[i]
                S.add(tuple(p))
    return S
def run(net,p):
    p=list(p)
    for a,b in net:
        if p[a]>p[b]: p[a],p[b]=p[b],p[a]
    return p
def ok(net,C): return all(run(net,p)==sorted(p) for p in C)
def formula(n,d):
    if d==1: return n-1
    if d==2: return n-1+(n-1)//2
    return 2*n-3
def build(n,d):                      # 0-based wires; edge k joins wires k-1,k (k=1..n-1)
    e=lambda k:(k-1,k)
    if d==1: return [e(k) for k in range(1,n)]
    if d==2:
        ev=[e(k) for k in range(2,n,2)]; return ev+[e(k) for k in range(1,n,2)]+ev
    return [e(k) for k in range(1,n)]+[e(k) for k in range(n-2,0,-1)]
def A(N):
    c=0;ctrl=0
    for n in range(2,N+1):
        for d in range(1,n):
            net=build(n,d); assert len(net)==formula(n,d),(n,d)
            CD,CT=cls(n,d,'D'),cls(n,d,'T')
            assert ok(net,CD) and ok(net,CT),(n,d); c+=1
            for i in range(len(net)):      # control: any deletion must break it
                assert not ok(net[:i]+net[i+1:],CD),(n,d,i); ctrl+=1
    # control: class for d+1 must defeat the smaller network
    for n in range(4,N+1):
        assert not ok(build(n,1),cls(n,2,'D')); assert not ok(build(n,2),cls(n,3,'D'))
    print(f"A ok: {c} (n,d) pairs up to n={N}, both classes; {ctrl} deletions all fail; wrong-d controls fail")
def minsize(C,n,cap):
    """breadth-first over images; prune by number of still-unsorted adjacent transpositions
    (one comparator changes at most one of them)"""
    idt=tuple(range(n)); tr=[]
    for k in range(n-1):
        p=list(idt);p[k],p[k+1]=p[k+1],p[k];tr.append(tuple(p))
    assert all(t in C for t in tr)
    C=sorted(C-{idt}-set(tr)); start=((1<<(n-1))-1,frozenset(C)); cur={start}; m=0
    while True:
        if any(a==0 and not s for a,s in cur): return m
        if m==cap: return None
        nx=set()
        for a,s in cur:
            for i in range(n):
                for j in range(i+1,n):
                    b=a&~(1<<i) if j==i+1 else a
                    if bin(b).count('1')>cap-m-1: continue
                    t=set()
                    for p in s:
                        if p[i]>p[j]:
                            q=list(p);q[i],q[j]=q[j],q[i];p=tuple(q)
                        if p!=idt:t.add(p)
                    if b==a and t==s: continue
                    nx.add((b,frozenset(t)))
        cur=nx;m+=1
        if not cur:return None
def B(N):
    for n in range(2,N+1):
        for d in range(1,n):
            for kind in 'DT':
                f=formula(n,d);C=cls(n,d,kind)
                assert minsize(C,n,f-1) is None,(kind,n,d)
                if n<=5: assert minsize(C,n,f)==f     # control: the same search does find size f
                print(f"B {kind} n={n} d={d}: no network of size {f-1}, formula {f}",flush=True)
    print(f"B ok: 2 <= n <= {N}, all d, both classes")
def charge(net,n):
    """number of windows without a charge, for the lemma in the proof"""
    cnt=[0]*n
    for a,b in net:
        if b==a+1: cnt[b]+=1
    assert all(cnt[1:]); S=[k for k in range(1,n) if cnt[k]==1]; bad=0
    for i,j in zip(S,S[1:]):             # window = wires i..j+1 (1-based) = i-1..j (0-based)
        if not(any(b-a>1 and i-1<=a and b<=j for a,b in net) or any(cnt[k]>2 for k in range(i+1,j))): bad+=1
    return bad
def Cc(trials):
    random.seed(1226);good=0;withsingles=0;d2bad=0
    for n in range(4,9):
        W=cls(n,3,'D'); prs=[(a,b) for a in range(n) for b in range(a+1,n)]
        wt=[6 if b==a+1 else 2 if b==a+2 else 1 for a,b in prs]
        for _ in range(trials):
            net=random.choices(prs,wt,k=8*n)
            if not ok(net,W): continue
            i=0;order=list(range(len(net)));random.shuffle(order);keep=set(order)
            for x in order:               # reduce to an irredundant network
                t=[net[y] for y in sorted(keep-{x})]
                if ok(t,W): keep.discard(x)
            net=[net[y] for y in sorted(keep)]
            assert len(net)>=2*n-3 and charge(net,n)==0,(n,net); good+=1
            withsingles+=len(net)==2*n-3
        d2bad+=charge(build(n,2),n)       # control: d=2 networks violate the lemma
    assert d2bad>0 and good>100
    print(f"C ok: {good} irredundant random networks for d=3, lemma holds in all, {withsingles} have size 2n-3; control d=2: {d2bad} uncharged windows")
A(int(sys.argv[1]));Cc(int(sys.argv[2]));B(int(sys.argv[3]))
