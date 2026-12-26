import math
# exact worst width over all trees with n vertices: dynamic program over (L,R,a,b,dl,dr) states, no pruning (every distinct state is kept)
def states(nmax, factor, c0, lo, hi):
    S={1:{(0,0,1,1,None,None)}}
    def d_of(I,h,e):
        D=2*I+c0+20*h if factor==3 else 3*I+c0+20*h
        ok = e is not None and ((3*D<=4*e and 10*e<=23*D) if factor==3 else (D<=4*e and e<=4*D))
        return factor*D if ok else D
    def attach(l,r):
        L=R=0; a=b=1; dl=dr=None
        if l is not None:
            Lw,Rw,aw,bw,dlw,drw=l; dl=d_of(Rw,bw,dlw); L=dl+Lw; a=1+aw
        if r is not None:
            Lw,Rw,aw,bw,dlw,drw=r; dr=d_of(Lw,aw,drw); R=dr+Rw; b=1+bw
        return (L,R,a,b,dl,dr)
    res={1:0}
    for n in range(2,nmax+1):
        c=set()
        for s in S[n-1]: c.add(attach(None,s))
        for k in range(1,(n-1)//2+1):
            for x in S[k]:
                for y in S[n-1-k]:
                    c.add(attach(x,y))
                    if k==n-1-k: c.add(attach(y,x))
        S[n]=c; res[n]=max(s[0]+s[1] for s in S[n])
        print(factor,n,len(S[n]),res[n],flush=True)
    return res
new=states(19,3,1000,0,0); o=states(19,20,200,0,0)
for n in (8,12,14,19): print('n=%d  max width old=%d new=%d'%(n,o[n],new[n]))
