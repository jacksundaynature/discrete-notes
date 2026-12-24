# K lemma, M=2,3,4, 1<=u<=14: certificate by outward-rounded interval arithmetic (iv.py).   Usage: python3 -B cert_boxes.py [control]
# The accepted number is the lower end of an enclosure, so it is a proved lower bound; no separate error estimate is needed.
# Box (u,s,z,n) in [ul,uh]x[sl,sh]x[zl,zh]x[nl,nh].  By the monotonicity in Section 10.2 of paper.md the bound uses corner values only.
# Boxes are floats; bisection at a float mid gives [a,mid],[mid,b], whose union is [a,b] whether or not mid is rounded.
# A box is dropped only if float(ul*sl)>1, nl>uh, zh<sl/2 or sl>1/M+1e-12; correct rounding is monotone, so then the box really is outside the domain.
import sys,time
import numpy as np
from iv import *
def eta(M): return I(481.0)/I(10000.0*M)+I(1.0)/I(12.0*(M+1))
def bound(B,M,et,terms):
    ul,uh,sl,sh,zl,zh,nl,nh=B; zl=np.maximum(zl,sl/2); nh=np.maximum(np.minimum(nh,uh),nl)
    wl=I(nl)/uh; wh=I(nh)/ul; ps=I(np.zeros_like(ul))
    for r in range(1,terms+1):
        p=I(zh)+I(sh)*(r-.5); ps=ps+ilnp(I(1.0)/p)-ilnp(I(1.0)/(p+wl))
    lin=imin(wh,imax(1.0-I(zl)-(M-1.0)*I(sl),0.0)); rr=imax(1.0-(1.0+I(nl))*M/uh,0.0)
    X=np.minimum(1.0,(I(uh)/(M+I(nl))).hi); pos=sl>0; X=np.where(pos,np.minimum(X,(I(1.0)/(I(np.where(pos,sl,1.0))*(2.0*M+1))).hi),X)   # X >= true upper end for x
    X=I(X); T=lambda a:I(ul)*itau(a/ul); tz=itau(zl)                                    # T(a) with u=ul
    d1=I(ul)*(itau(I(zl)+I(nl)/ul)-tz); d2=I(ul)*(itau(I(zl)+I(nh)/ul)-tz)
    G=lambda a:imin(T(I(nl)+a-0.5)-d1,T(I(nh)+a-0.5)-d2)
    v0=G(I(1.0))+ps; ast=1.0+X*(M-1.0); base=ps-(M-1.0)*X*lin
    vX=imin(imin(G(I(1.0))-X,G(ast)-X*M-(M-1.0)*X*X*rr),G(I(float(M)))-X*M-(M-1.0)*X*rr)+base
    c=I(uh)-X*M; qX=imax(c*sh,0.0); q0=I(uh)*sh; l0=I(uh)/3.0; lX=c/3.0
    LX=0.5*iln(1.0+qX)+et; L0=LX+0.5*(q0-qX)/(1.0+qX)
    return np.maximum(imin(v0-l0,vX-lX).lo,imin(v0-L0,vX-LX).lo)
def run(M,extra=0.0,drop=0,limit=120):
    et=eta(M)+extra; terms=M-1-drop
    U=np.arange(1,14,.5); S=np.arange(0,1/M,1/32); Zs=np.concatenate([[0,1/64,1/32,1/16],np.arange(1/8,1,1/8)]); Ze=np.concatenate([Zs[1:],[1.]]); Ns=np.arange(1,14,.5)
    assert U[-1]+.5==14 and S[-1]+1/32>=1/M and Ns[-1]+.5==14
    g=np.array(np.meshgrid(*[np.arange(len(v)) for v in (U,S,Zs,Ns)],indexing='ij')).reshape(4,-1)
    stack=[np.array([U[g[0]],U[g[0]]+.5,S[g[1]],S[g[1]]+1/32,Zs[g[2]],Ze[g[2]],Ns[g[3]],Ns[g[3]]+.5])]; tot=acc=0; mn=INF; t=time.time()
    while stack:
        B=stack.pop(); ul,uh,sl,sh,zl,zh,nl,nh=B
        B=B[:,(nl<=uh)&(zh>=sl/2)&(ul*sl<=1)&(sl<=1/M+1e-12)]
        if B.shape[1]==0: continue
        v=bound(B,M,et,terms); assert not np.any(np.isnan(v)); tot+=len(v); ok=v>0; acc+=ok.sum(); mn=min(mn,v[ok].min()) if ok.any() else mn; B=B[:,~ok]
        if B.shape[1]==0: continue
        w=np.array([(B[1]-B[0])/B[0]*1.5,(B[3]-B[2])/(B[4]+B[5]+B[2]+.05)*1.5,(B[5]-B[4])/(B[4]+B[2]/2+.05)*1.5,(B[7]-B[6])/B[6]])
        if w.max(axis=0).min()<1e-3 or time.time()-t>limit: return 'NOT CERTIFIED'
        k=w.argmax(axis=0)
        for i in range(4):
            b=B[:,k==i]
            if b.shape[1]: mid=(b[2*i]+b[2*i+1])/2; b1=b.copy(); b2=b.copy(); b1[2*i+1]=mid; b2[2*i]=mid; stack+=[b1,b2]
    return 'CERTIFIED boxes %d accepted %d smallest accepted lower bound %.2e'%(tot,acc,mn)
if __name__=='__main__':
    for M in (2,3,4): print('M',M,run(M))
    print('controls: target +0.15, M=2:',run(2,extra=.15,limit=20),'| one supply term fewer, M=3:',run(3,drop=1,limit=20),'| no supply, M=2:',run(2,drop=1,limit=20))
