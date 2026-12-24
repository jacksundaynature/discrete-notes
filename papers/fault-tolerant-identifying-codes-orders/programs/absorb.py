"""checks Step 1 of Section 8 (slack absorbed by X, few extra edges in H) for many d and n: builds H, checks the conditions between detectors from the definition,
the maximum degree of the forbidden graph, and that the row sizes add up to the free degrees.  argument 'break' uses a wrong residue as a control."""
import sys,itertools,os
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from val import P,slack,f
wrong=len(sys.argv)>1
def good(k,a,b):
    p,q=len(a-b),len(b-a);return max(p,q)>=2 if k=='DET' else p+q>=(3 if k=='ERR' else 2)
def build(k,d,n):
    s=f(k,d,n);t=slack(k,d,n,s);E=[]
    if k=='RED':
        r=(t if d%2==0 or t%2==0 else -t)%4;X=(t-r)//2
        if wrong:r=(r+1)%4
        assert X>=0 and (t-r)%2==0 and (s-r)%4==0 and s>=5*r;o=0
        for i in range(r+(s-5*r)//4):
            m=4 if i<r else 3;E+=[(o,o+j) for j in range(1,m+1)];o+=m+1
        return s,X,E,[],r
    if k=='DET':
        e0=(t-3*(s%2))//2;e=e0%3;X=(e0-e)//3
        if wrong:e=(e+1)%3
        assert e0>=0 and (s+e)%3==0;h=(s+e)//3;cyc=[(i,(i+1)%h) for i in range(h)];sp={2*i for i in range(e)}
    else:
        x0=t%2;e0=(t-5*x0)//2;e=e0%5;X=x0+2*(e0-e)//5
        if wrong:e=(e+1)%5
        assert e0>=0 and 2*(s+e)%5==0;h=2*(s+e)//5;assert h%2==0
        cyc=[(i,(i+1)%h) for i in range(h)]+[(i,i+h//2) for i in range(h//2)];sp={2*i for i in range(e)}
    x=h;mid=[]
    for i,(u,v) in enumerate(cyc):
        if i in sp:E.append((u,v))
        else:E+=[(u,x),(x,v)];mid.append(x);x+=1
    if k=='DET':
        for i in range(h):E.append((i,x));x+=1
    assert x==s;pr=[]
    if k=='DET':
        b=len(mid)//2;pr=[(mid[i],mid[i+b]) for i in range(b)]
    return s,X,E,pr,e
cnt=0;fail=0;mx=0
for d in (6,7,10,13,20,31):
    for k in ('RED','DET','ERR'):
        p,q=P[k](d);n0=int((1.2 if k=='RED' else 2.2)*d*q/p)+30
        for n in range(n0,n0+2*q+2):
            if n*d%2:continue
            cnt+=1
            try:s,X,E,pr,_=build(k,d,n)
            except AssertionError:fail+=1;continue
            N=[{v} for v in range(s)]
            for u,v in E:N[u].add(v);N[v].add(u)
            ok=len(set(map(frozenset,E)))==len(E) and all(len(a)>=(3 if k=='ERR' else 2) for a in N)
            near=[set().union(*(N[w] for w in N[v])) for v in range(s)]
            ok=ok and all(good(k,N[u],N[v]) for u in range(s) for v in near[u] if v!=u)
            ok=ok and all(b not in near[a] for a,b in pr)
            B={v:0 for v in range(s)}
            for a,b in pr:B[a]+=1;B[b]+=1
            mx=max(mx,max(len(near[v])-1+B[v] for v in range(s)))
            rows=n-s-len(pr);z=2 if k=='RED' else 3;g=sum(d+1-len(N[v])-B[v] for v in range(s))
            ok=ok and rows>=X>=0 and g==z*rows+X
            fail+=not ok
print('cases',cnt,'failed',fail,'largest forbidden degree',mx)
sys.exit(fail>0)
