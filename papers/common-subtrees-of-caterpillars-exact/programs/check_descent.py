#!/usr/bin/env python3
"""The descent in the proof of Lemma 2: for random orders and patterns on j+2 points it must end with a violated condition.
Control: with one point less in A the descent can fail."""
import itertools,random
def descend(P,sig,l,h,A,B):
    """P[0] = pi_k, P[1..] = pi_1..; A before B in P[0].  Returns the type and the final sets."""
    pre=()
    for p in P[1:]:
        cl=lambda d,c:sum(v==c for e,v in sig.items() if e[:len(d)]==d)
        a=sorted(A,key=p.__getitem__); b=sorted(B,key=p.__getitem__)
        lp,hp=cl(pre+(1,),'L'),cl(pre+(1,),'H'); lm,hm=cl(pre+(-1,),'L'),cl(pre+(-1,),'H')
        Ap,Bp=a[:lp+1],b[len(b)-hp-1:]; Am,Bm=a[len(a)-lm-1:],b[:hm+1]
        if len(Ap)==lp+1 and len(Bp)==hp+1 and p[Ap[-1]]<p[Bp[0]]: A,B,pre=Ap,Bp,pre+(1,)
        elif len(Am)==lm+1 and len(Bm)==hm+1 and p[Bm[-1]]<p[Am[0]]: A,B,pre=Am,Bm,pre+(-1,)
        else: return None
    return pre,A,B
def violated(P,sig,e,A,B):
    for x in A:
        for y in B: assert P[0][x]<P[0][y] and all((p[x]<p[y])==(s>0) for p,s in zip(P[1:],e))
    c=sig[e]; return c=='M' or (c=='L' and len(A)>=2) or (c=='H' and len(B)>=2)
if __name__=='__main__':
    rg=random.Random(3); cnt={}; fail=0; tried=0
    for _ in range(20000):
        k=rg.choice((2,3,4,5)); E=list(itertools.product((1,-1),repeat=k-1)); w=rg.choice(('LH','LHM','LLH','LHMM')); sig={e:rg.choice(w) for e in E}
        l=sum(v=='L' for v in sig.values()); h=sum(v=='H' for v in sig.values()); s=l+h+2; P=[list(range(s))]+[rg.sample(range(s),s) for _ in range(k-1)]
        r=descend(P,sig,l,h,list(range(l+1)),list(range(l+1,s))); assert r and violated(P,sig,*r); a=(k,sig[r[0]]); cnt[a]=cnt.get(a,0)+1
        if l:
            tried+=1; fail+=descend(P,sig,l,h,list(range(1,l+1)),list(range(l+1,s))) is None
    print('20000 random cases, violated letter by k:',dict(sorted(cnt.items()))); print('CONTROL one point less in A: the descent failed',fail,'times of',tried); assert fail
