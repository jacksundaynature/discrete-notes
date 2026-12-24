"""Section 7. RED:IC, d>=6: explicit code of size F(d,n) for every n with F(d,n)>=d+1, checked from the definitions.  usage: red.py D0 D1 SPAN   (SPAN: how many values of s above d)"""
import sys,itertools,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from val import f,slack
def graph_with_degrees(need,off):
    E=[];x=[[v,i] for i,v in enumerate(need)]
    while True:
        x.sort(reverse=True)
        k=x[0][0]
        if k==0:return E
        if x[k][0]==0:return None
        for i in range(1,k+1):x[i][0]-=1;E.append((off+x[0][1],off+x[i][1]))
        x[0][0]=0
def build(d,n):
    s=f('RED',d,n);t=slack('RED',d,n,s);assert s>=d+1
    r=(t if d%2==0 or t%2==0 else -t)%4;X=(t-r)//2;assert X>=0 and 2*X+r==t and (s-r)%4==0 and s>=4+r
    # stars on consecutive blocks; the first block is the big star
    H=set();c={0:1,1:2,2:2,3:3}[r];H|={frozenset((c,v)) for v in range(4+r) if v!=c}
    for o in range(4+r,s,4):H|={frozenset((o+1,o+j)) for j in (0,2,3)}
    k=s-1-d;M=set();top=(s-1)//2
    if k%2 and s%2==0:M|={frozenset((i,i+s//2)) for i in range(s//2)}
    for a in range(top,top-k//2,-1):
        assert a>=4;M|={frozenset((i,(i+a)%s)) for i in range(s)}
    big=[];j=X//2
    if X%2:
        assert k%2 and s%2 and r in(1,3)
        T=(0,1,3) if r==1 else (0,1,2);big.append(frozenset(T));add=[frozenset(p) for p in itertools.combinations(T,2)]
        if r==3:add.append(frozenset((4,5)))
        last=s-1;add.append(frozenset((last,c)))
        for o in range(4+r,s,4):add.append(frozenset((o-1,o+1)));add.append(frozenset((o,o+2)))
        assert not any(e in M or e in H for e in add) and len(set(add))==len(add);M|=set(add)
    R=[frozenset(e) for e in itertools.combinations(range(s),2) if frozenset(e) not in H and frozenset(e) not in M]
    R.sort(key=lambda e:sorted(((max(e)-min(e))%s,min(e))))
    bad={frozenset(range(5))-{c}} if r==1 else set()
    for _ in range(j):
        e=R.pop(0);w=next((x for x in R if not x&e and x|e not in bad),None)
        if w is None:return 'no partner'
        R.remove(w);bad.add(e|w);big.append(e|w)
    sets=R+big
    if len(sets)!=n-s:return 'number of sets %d %d'%(len(sets),n-s)
    E=[tuple(e) for e in H]+[(u,s+i) for i,a in enumerate(sets) for u in a]
    F=graph_with_degrees([d-len(a) for a in sets],s)
    return 'degrees not realizable' if F is None else (s,E+F)
def valid(d,n,s,E):
    if len(set(map(frozenset,E)))!=len(E) or any(u==v for u,v in E):return False
    N=[{v} for v in range(n)]
    for u,v in E:N[u].add(v);N[v].add(u)
    if any(len(a)!=d+1 for a in N):return False
    X=[frozenset(v for v in a if v<s) for a in N]
    if any(len(a)<2 for a in X):return False
    if len(set(X))<n:return False
    S=set(X);return not any(a-{u} in S for a in X for u in a)      # no two sets at symmetric difference 1
def d7():
    # the code of size 7 in a 7-regular graph with 24 vertices described in Section 7; two broken versions as controls
    H=[(0,1),(0,2),(0,3),(0,4),(1,5),(1,6)]
    S=[p for p in itertools.combinations(range(7),2) if p not in H[1:]]+[(2,3,4,5,6)]        # 16 pairs and Q
    F={frozenset((i,(i+a)%16)) for i in range(16) for a in(1,2,8)}-{frozenset((0,1))}|{frozenset((16,0)),frozenset((16,1))}
    E=H+[(u,7+i) for i,a in enumerate(S) for u in a]+[tuple(7+x for x in e) for e in F]
    return len(S)==17 and valid(7,24,7,E) and not valid(7,24,7,E[1:]) and not valid(7,24,6,E)
if __name__=='__main__':
    D0,D1,sp=map(int,sys.argv[1:4]);cnt=fail=ctl=0;why={}
    for d in range(D0,D1+1):
        q=2*d+1
        for n in range((d*q)//4-2,(q*(d+sp))//4+1):
            if n*d%2 or f('RED',d,n)<d+1:continue
            cnt+=1
            try:g=build(d,n)
            except AssertionError as e:g='assert'
            if isinstance(g,str) or not valid(d,n,*g):fail+=1;why.setdefault((d,g if isinstance(g,str) else 'invalid'),[]).append((n,f('RED',d,n)))
            elif valid(d,n,g[0]-1,g[1]):ctl+=1
    print('d',D0,'-',D1,'cases',cnt,'failed',fail,'still a code with one detector less',ctl);[print(k,v[:8]) for k,v in why.items()];g=d7();print('d=7, n=24, s=7:',g);sys.exit(bool(fail or ctl or not g))
