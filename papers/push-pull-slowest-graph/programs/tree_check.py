# Checks the chain of inequalities in the tree proof, exactly (Fractions), for random trees and random / adversarial connected orders:
#  1/A(S_{k}) <= star term;  star sum <= S(d;D sorted);  non-root S<=sum(D+1)/3;  root S<=sum(D+1)/3+(c-2)/3;  total <= n-5/3, equality only for the path from an end.
import random,sys
from fractions import Fraction as F
third=F(sys.argv[1]) if len(sys.argv)>1 else F(1,3)
r=random.Random(5);cnt=[0]*6;eq=0;best=-9;trees=0
def S(d,L):
    t=F(0);s=F(0)
    for D in sorted(L,reverse=True): t+=F(1,D)+F(1,d);s+=1/t
    return s
def run(par,order):
    global eq,best,trees
    n=len(par);ad=[[] for _ in par]
    for v,p in enumerate(par):
        if p>=0: ad[v].append(p);ad[p].append(v)
    d=[len(x) for x in ad];ins={order[0]};pr={order[0]:-1};ch={v:[] for v in range(n)};W=F(0);trees+=1;bnd=F(0)
    A=sum(F(1,d[order[0]])+F(1,d[w]) for w in ad[order[0]])
    star={}
    for v in order[1:]:
        u=next(w for w in ad[v] if w in ins);W+=1/A
        pend=sum(F(1,d[u])+F(1,d[w]) for w in ad[u] if w not in ins)
        cnt[0]+=1/A>1/pend;star[u]=star.get(u,F(0))+1/pend;ch[u].append(d[v]);ins.add(v)
        A-=F(1,d[u])+F(1,d[v]);A+=sum(F(1,d[v])+F(1,d[w]) for w in ad[v] if w not in ins)
    for u,L in ch.items():
        if not L: continue
        s=S(d[u],L);cnt[1]+=star[u]>s;c=len(L);root=u==order[0];b=sum(D+1 for D in L)*third+(F(c-2,3) if root else 0);cnt[2+root]+=s>b;bnd+=b
    if third==F(1,3): cnt[4]+=bnd!=n-F(5,3)
    cnt[5]+=W>n-F(5,3)
    ispath=max(d)<=2 and d[order[0]]==1
    if W==n-F(5,3): eq+=1;assert ispath
    if not ispath: best=max(best,float(W-(n-F(5,3))))
for t in range(4000):
    n=r.randint(3,40);k=r.random()
    par=[-1]+[(v-1 if r.random()<k else r.randrange(max(0,v-r.choice((2,5,40))),v)) for v in range(1,n)]
    ad=[[] for _ in par]
    for v in range(1,n): ad[v].append(par[v]);ad[par[v]].append(v)
    s=r.randrange(n) if r.random()<.5 else 0;o=[s];B=list(ad[s]);I={s};m=r.random()
    while B:
        B.sort(key=lambda x:len(ad[x]));v=B.pop(0) if r.random()<m else B.pop(r.randrange(len(B)))
        o.append(v);I.add(v);B+=[w for w in ad[v] if w not in I]
    run(par,o)
print('slope',third,'trees',trees,'violations [1/A<=star, star<=sorted, nonroot, root, total identity, W<=n-5/3] =',cnt,'equalities (all paths from an end)',eq,'best non-path excess %.6f'%best)
sys.exit(3 if any(cnt) else 0)                      # exit status 3 if there is a violation
