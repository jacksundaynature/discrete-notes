"""Test of Lemma 2.2 on graphs with large degrees: chains and trees of cliques and stars, joined by single edges, random and greedy (smallest next rate) orders.
Slow step k: A_k <= 1/4; v_k the next vertex.  Tested, exact:  sum over slow steps of (d(v_k)/2+1) <= n-1,  and the sum of 1/A_k <= 6(n-1).
Not part of the proofs.  Exit status 3 on a failure or an undetected control."""
import random,sys
from fractions import Fraction as F
random.seed(5);bad=[0,0];ctl=[0,0];N=slow=0;hi=0;hs=0
def graph():
    B=[];E=[];n=0
    for _ in range(random.randint(2,9)):
        s=random.choice((1,3,8,15,30,45));V=list(range(n,n+s));n+=s;kind=random.random()
        E+=[(u,v) for i,u in enumerate(V) for v in V[:i]] if kind<.6 else [(V[0],v) for v in V[1:]]
        if B:E.append((random.choice(random.choice(B[-2:]))if random.random()<.6 else B[-1][0],V[0] if random.random()<.6 else random.choice(V)))
        B.append(V)
    return n,E
for _ in range(400):
    n,E=graph()
    if n<3:continue
    nb=[set() for _ in range(n)]
    for u,v in E:nb[u].add(v);nb[v].add(u)
    d=[len(x) for x in nb]
    for mode in range(4):
        s=random.randrange(n);S={s};r={v:F(1,d[s])+F(1,d[v]) for v in nb[s]};T=F(0);D=F(0);D2=0
        while len(S)<n:
            A=sum(r.values());T+=1/A;m=max(r.values())
            v=random.choice(list(r)) if mode<2 else (max(r,key=lambda x:(r[x],-x)) if mode==2 else min(r,key=lambda x:(sum(y not in S for y in nb[x]),x)))
            if A<=F(1,4):slow+=1;D+=F(d[v],2)+1;D2+=d[v]
            S.add(v);del r[v]
            for w in nb[v]:
                if w not in S:r[w]=r.get(w,0)+F(1,d[v])+F(1,d[w])
        N+=1;bad[0]+=D>n-1;bad[1]+=T>6*(n-1);ctl[0]+=2*D2>n-1;ctl[1]+=T>F(7,10)*(n-1);hi=max(hi,T/(n-1));hs=max(hs,F(D2,n-1))
print('orders',N,'slow steps',slow,'failures',bad,'controls (2 sum d <= n-1, sum 1/A <= 0.7(n-1)) fail',ctl,'largest sum of 1/A over n-1: %.4f, of d(v) over slow steps over n-1: %.4f'%(hi,hs))
sys.exit(3 if any(bad) or not all(ctl) else 0)
