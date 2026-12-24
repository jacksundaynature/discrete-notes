"""Tests that try to break check_pair.py. Standard library only.
1 On real periodic packings the states made from the geometry are in the tables, all steps are >= 0, and the sums of both kinds add up to D h (Q covered - P cells).
2 Controls: change one value, delete one state, raise the bound. Each must fail.
3 The constant of the error term."""
import sys,random,copy
from fractions import Fraction
from check_pair import load,check,TR
def places(a,b,H,W): return [(d,tuple(((r+(d=='V')*t)%H,(c+(d=='H')*t)%W) for t in range(a if d=='H' else b))) for d in 'HV' for r in range(H) for c in range(W)]
def fill(pl,own,rng):
    pl=pl[:];rng.shuffle(pl);new=[]
    for p in pl:
        if all(x not in own for x in p[1]):
            new.append(p)
            for x in p[1]: own[x]=p
    return new
def sparse(a,b,H,W,rng,tries):
    pl=places(a,b,H,W);at={}
    for p in pl:
        for x in p[1]: at.setdefault(x,[]).append(p)
    own={};bars=set(fill(pl,own,rng))
    for _ in range(tries):
        r0,c0,s=rng.randrange(H),rng.randrange(W),rng.randint(1,max(a,b));old={own[x] for i in range(s) for j in range(s) for x in [((r0+i)%H,(c0+j)%W)] if x in own};cs=sorted(x for p in old for x in p[1])
        for x in cs: del own[x]
        new=fill(sorted({p for x in cs for p in at[x]}),own,rng)
        if sum(len(p[1]) for p in new)>len(cs):
            for p in new:
                for x in p[1]: del own[x]
            for p in old:
                for x in p[1]: own[x]=p
        else: bars=(bars-old)|set(new)
    return sorted(bars)
def standard(a,b):
    N=a*b+1;return N,N,[p for p in places(a,b,N,N) if (p[1][0][1]+a*p[1][0][0])%N==(0 if p[0]=='H' else a)]
def total(cert,H,W,bars,w):
    h_,F,S,phi=cert;a,b,h,D,P,Q=(h_[k] for k in ('a','b','h','D','P','Q'));L=a if w==0 else b;ty={};la={}
    for d,cs in bars:
        for t,x in enumerate(cs):
            if d=='H': la[x]='abcdefghij'[t];ty[x]='<' if t==0 else '>' if t==L-1 else '='
            else: la[x]=ty[x]='^' if t==0 else 'v' if t==len(cs)-1 else '|'
    for r in range(H):
        c0=next(c for c in range(W) if (r,c) in ty);k=0
        for z in range(1,W+1):
            x=(r,(c0+z)%W)
            if x in ty:k=0
            else:k+=1;assert k<L,'not maximal';ty[x]='.';la[x]=str(k)
    col=lambda D_,r,c:''.join(D_[(r+i)%H,c%W] for i in range(h));s=0;mn=None
    for r in range(H):
        for c in range(W):
            p,cc,cur,t,n=col(ty,r,c-1),col(ty,r,c),col(la,r,c),col(ty,r,c+1),col(la,r,c+1);v=F[w][p,cur]-F[w][cc,n]
            if w==0: v+=D*(Q*sum(x!='.' for x in cc)-h*P)+S.get((p[1:],cur[1:],t[1:]),0)-S.get((p[:-1],cur[:-1],t[:-1]),0)
            for i in range(h-2):
                z=[p[i:i+3],cc[i:i+3],t[i:i+3]]
                if w==0: v-=phi.get(''.join(z[c_][r_] for r_ in range(3) for c_ in range(3)),0)
                else: v+=phi.get(''.join(TR[z[r_][c_]] for r_ in range(3) for c_ in range(3)),0)
            s+=v;mn=v if mn is None or v<mn else mn
    return s,mn
def main(fn):
    cert=load(fn);h_,F,S,phi=cert;a,b,h,D,P,Q=(h_[k] for k in ('a','b','h','D','P','Q'));rng=random.Random(11);n=0;ds=[]
    for k in range(13):
        if k==0: H,W,B=standard(a,b)
        else: H,W=rng.randint(2*b,4*b),rng.randint(2*a+1,4*a);B=sparse(a,b,H,W,rng,[0,200,2000][k%3])
        cov=sum(len(p[1]) for p in B);BT=[('V' if d=='H' else 'H',tuple((c,r) for r,c in cs)) for d,cs in B]
        s1,m1=total(cert,H,W,B,0);s2,m2=total(cert,W,H,BT,1);assert m1>=0 and m2>=0 and s1+s2==D*h*(Q*cov-P*H*W),(k,s1,s2);n+=1;ds.append(str(Fraction(cov,H*W)))
        if k==0: assert Q*cov==P*H*W and m1==m2==s1==s2==0
    print('identity and signs hold on',n,'maximal packings with densities',ds)
    bad=lambda c:[(neg,len(miss)) for neg,miss in check(*c,show=False)]

    H,W,B=standard(a,b);rec={'F1':set(),'phi':set()}
    c=copy.deepcopy(cert)
    base=[k for k in sorted(F[0])];res=[]
    def tight(change):
        for k in change[1]:
            c=copy.deepcopy(cert);change[0](c,k);s,m=total(c,H,W,B,0)
            if m<0:
                v=bad(c);assert any(x or y for x,y in v),'control not detected';return k,v
        raise SystemExit('no control found')
    def f1(c,k): c[1][0][k]-=1
    def ph(c,k):
        from check_pair import lr,ud
        for x in {k,lr(k),ud(k),lr(ud(k))}: c[3][x]=c[3].get(x,0)+1
    print('control: F1 lowered by 1 at',tight((f1,rng.sample(base,len(base)))))
    print('control: phi raised by 1 at',tight((ph,rng.sample(sorted(phi),len(phi)))))
    if S:
        def ss(c,k): c[2][k]+=1
        print('control: S raised by 1 at',tight((ss,rng.sample(sorted(S),len(S)))))
    c=copy.deepcopy(cert);k=rng.choice(sorted(F[1]));del c[1][1][k];v=bad(c);assert any(x or y for x,y in v),'control not detected';print('control: state deleted',k,v)
    c=({**h_,'P':P*10**6+1,'Q':Q*10**6},tuple({k:v*10**6 for k,v in f.items()} for f in F),{k:v*10**6 for k,v in S.items()},{k:v*10**6 for k,v in phi.items()});v=bad(c);assert any(x or y for x,y in v),'control not detected';print('control: bound raised by 1e-6/Q',v)
    R=[max(f.values())-min(f.values()) for f in F];mp=max(map(abs,phi.values()));ms=max(map(abs,S.values()),default=0);C=h-1+Fraction(R[0]+R[1]+2*(h-1)*(h-2)*mp+2*ms,D*Q*h);print('range of F1',R[0],'range of F2',R[1],'max |phi|',mp,'max |S|',ms,'constant of the error term',C,'=',float(C))
if __name__=='__main__': main(sys.argv[1])
