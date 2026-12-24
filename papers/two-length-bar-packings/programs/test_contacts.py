"""Tests of Section 14: Proposition 12, Theorem 13, Lemma 14 and the bound of Theorem 15, on maximal packings of tori. Standard library only.
All assertions use integers and fractions. The search uses floating-point scores and probabilities to select packings.
Every statement is an assertion, so the exit status is 0 only if all of them hold. Do not use the option -O. Usage: python3 test_contacts.py"""
import random,math
from fractions import Fraction as Fr
def places(a,b,H,W):
    return [('H',tuple((r,(c+t)%W) for t in range(a))) for r in range(H) for c in range(W)]+[('V',tuple(((r+t)%H,c) for t in range(b))) for r in range(H) for c in range(W)]
def fill(P,own,rng):
    """adds bars in random order as long as possible"""
    P=list(P);rng.shuffle(P);new=[]
    for p in P:
        if not any(x in own for x in p[1]):
            new.append(p)
            for x in p[1]: own[x]=p
    return new
def standard(a,b):
    N=a*b+1;return N,N,[p for p in places(a,b,N,N) if (p[1][0][1]+a*p[1][0][0])%N==(0 if p[0]=='H' else a)]
def transpose(B): return [('V' if o=='H' else 'H',tuple((c,r) for r,c in cs)) for o,cs in B]
def half(a,b,H,W,B):
    """the vertical bars: P_1, V, number of bad chains, number G of bars with both sides in bad chains, number of repeated gaps (0 if the map of the lemma is injective)"""
    A=a-1;own={x:i for i,(_,cs) in enumerate(B) for x in cs};assert len(own)==sum(len(cs) for _,cs in B)
    kind=[o for o,_ in B];V=[i for i in range(len(B)) if kind[i]=='V'];nb={}
    for i in V:
        for d in (1,-1): nb[i,d]=[(t,own.get((r,(c+d)%W))) for t,(r,c) in enumerate(B[i][1]) if (r,(c+d)%W) in own];assert nb[i,d],'not maximal'
    seen={};bad=set();excess=0;n=0
    for s in nb:
        if s in seen: continue
        n+=1;seen[s]=n;todo=[s];v=twice=0
        while todo:
            i,d=todo.pop();v+=1
            for _,j in nb[i,d]:
                if kind[j]=='H': twice+=2;continue
                twice+=1
                if (j,-d) not in seen: seen[j,-d]=n;todo.append((j,-d))
        assert twice%2==0;c=twice//2;assert c>=v-1;excess+=c-v
        if c==v-1: bad.add(n)
    ends=sum(kind[own[y]]=='H' for i in range(len(B)) if kind[i]=='H' for y in [(B[i][1][-1][0],(B[i][1][-1][1]+1)%W)] if y in own)
    short=0
    for r in range(H):
        L=[(r,c) in own for c in range(W)];assert True in L,'not maximal';k=L.index(True);g=0
        for x in L[k+1:]+L[:k+1]:
            if x:
                if g: assert g<=A,'not maximal';short+=A-g
                g=0
            else: g+=1
    used=[];G=0
    for i in V:
        if seen[i,1] not in bad or seen[i,-1] not in bad: continue
        G+=1
        if b==2: continue # the lemma needs b>=4, the gap itself b>=3
        t={t for d in (1,-1) for t,_ in nb[i,d]};assert t<={0,b-1} # contacts only in the first and the last row
        r,c=B[i][1][0];g=((r+b)%H,c) if b-1 in t else ((r-1)%H,c) # the cell below if there is a contact in the last row, otherwise the cell above
        assert g not in own and (g[0],(c+1)%W) in own and (g[0],(c-1)%W) in own;used.append(g)
    return A*(excess+ends)+short,len(V),len(bad),G,len(used)-len(set(used))
def check(a,b,H,W,B):
    A,Bb=a-1,b-1;k=A*Bb-A-Bb;X=sum(len(cs) for _,cs in B);E=H*W-X;T=(a*b+1)*X-(a+b)*H*W
    P1,V,b1,G1,r1=half(a,b,H,W,B);P2,Hn,b2,G2,r2=half(b,a,W,H,transpose(B))
    assert E==A*Bb*V+A*(Hn-V)-P1==A*Bb*Hn+Bb*(V-Hn)-P2 and P1-P2==k*(V-Hn) and T==b*P1+a*P2+(b-a)*(Hn-V)
    if k: assert k*T==(k*b-(b-a))*P1+(k*a+(b-a))*P2
    if min(a,b)>=3 and b1==b2==0: assert P1>=0 and P2>=0 and T>=0
    assert 2*b1<=V+G1 and 2*b2<=Hn+G2
    if b>=4 and a>=3: assert r1==0 and 2*P1>=-A*V
    if a>=4 and b>=3: assert r2==0 and 2*P2>=-Bb*Hn
    if min(a,b)>=4: assert Fr(X,H*W)>=low(a,b)
    return b1,G1,b2,G2,V,r1+r2
def low(a,b):
    A,B=a-1,b-1;p=A*B-A-Fr(B,2);q=A*B-Fr(A,2)-B;return 1/(1+(A*(B-Fr(1,2))*p+A*q)/(a*q+b*p))
def move(a,b,H,W,B,at,rng):
    own={x:p for p in B for x in p[1]};r0,c0=rng.randrange(H),rng.randrange(W);h,w=rng.randint(1,b),rng.randint(1,a+1)
    old={own[x] for i in range(h) for j in range(w) for x in [((r0+i)%H,(c0+j)%W)] if x in own};cs=[x for p in old for x in p[1]]
    for x in cs: del own[x]
    return sorted((set(B)-old)|set(fill(sorted({p for x in cs for p in at[x]}),own,rng)))
def main():
    rng=random.Random(20261225);n=0;tot=[0]*4;free=0
    for a in range(2,9):
        for b in range(2,9):
            assert (a*b+1)*sum(len(c) for _,c in standard(a,b)[2])==(a+b)*(a*b+1)**2 and check(a,b,*standard(a,b))[:4]==(0,0,0,0)
            for _ in range(40):
                H,W=rng.randint(2*b+1,3*b+2),rng.randint(2*a+1,3*a+2);o=check(a,b,H,W,fill(places(a,b,H,W),{},rng));n+=1;tot=[x+y for x,y in zip(tot,o)];free+=o[0]==o[2]==0
    print(n,'random maximal packings, 2<=a,b<=8: all assertions hold; bad chains and bars with two bad sides (vertical, horizontal):',tot,'; packings without bad chains:',free,flush=True)
    for a,b in [(3,4),(4,3),(4,4),(4,5),(5,4),(5,5),(4,6),(6,4),(4,7),(7,4)]: # packings with many bad chains, by simulated annealing
        n=0;most=(0,);tot=[0]*4;rep=0
        for _ in range(3):
            H,W=rng.randint(2*b+1,3*b),rng.randint(2*a+1,3*a);P=places(a,b,H,W);at={}
            for p in P:
                for x in p[1]: at.setdefault(x,[]).append(p)
            B=fill(P,{},rng);val=lambda o:(o[0]+2*o[1])/max(1,o[4]);s=val(check(a,b,H,W,B))
            for k in range(1500):
                C=move(a,b,H,W,B,at,rng);o=check(a,b,H,W,C);n+=1;t=val(o);tot=[x+y for x,y in zip(tot,o)];rep+=o[5]
                if t>=s or rng.random()<math.exp((t-s)/(.6*(1-k/1500)+.02)): B,s=C,t
                most=max(most,(t,o[0],o[1],o[4]))
        print((a,b),n,'packings from the search: all assertions hold; largest (bad chains+2G)/V %.2f with bad chains, G, V ='%most[0],most[1:],'; totals',tot,'; repeated gaps',rep,flush=True)
    for m in range(4,40): assert low(m,m)==Fr(4*m,2*m*m+m+1)
    for a in range(4,40):
        for b in range(4,200): assert low(a,b)==low(b,a)<=Fr(a+b,a*b+1)
    for a,b in [(4,29),(4,1000),(5,61),(6,91),(10,1000)]: print((a,b),'lower bound of Theorem 15:',low(a,b),'= %.5f, conjecture %.5f'%(low(a,b),Fr(a+b,a*b+1)))
    # controls
    H,W,B=standard(4,5);c=0
    for i in range(len(B)):
        try: check(4,5,H,W,B[:i]+B[i+1:])
        except AssertionError: c+=1
    assert c==len(B);print('control: one bar removed from the packing S for (4,5), noticed in',c,'of',len(B),'cases')
if __name__=='__main__': main()
