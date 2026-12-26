import math
# exact worst width over all trees with n vertices: dynamic program over (L,R,a,b,dl,dr) states, Pareto-pruned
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
    def prune(states):
        # keep, for each (a,b,dl,dr), the Pareto-maximal (L,R)
        g={}
        for s in states: g.setdefault(s[2:],[]).append(s[:2])
        out=set()
        for k,v in g.items():
            v=sorted(set(v),reverse=True); best=-1
            for L,R in v:
                if R>best: out.add((L,R)+k); best=R
        return out
    res={1:0}
    for n in range(2,nmax+1):
        c=set()
        for s in S[n-1]: c.add(attach(None,s))
        for k in range(1,(n-1)//2+1):
            for x in S[k]:
                for y in S[n-1-k]:
                    c.add(attach(x,y))
                    if k==n-1-k: c.add(attach(y,x))
        S[n]=prune(c); res[n]=max(s[0]+s[1] for s in S[n])
        if len(S[n])>6000: break
    return res
new=states(64,3,1000,0,0); o=states(64,20,200,0,0)
for n in sorted(set(new)&set(o)):
    if n in (8,12,14,16,24,32,48,64) or n==max(set(new)&set(o)):
        print('n=%d  max width old=%d new=%d  log_n old=%.2f new=%.2f'%(n,o[n],new[n],math.log(o[n])/math.log(n),math.log(new[n])/math.log(n)))
ns=sorted(set(new)&set(o))
a,b=ns[len(ns)//2], ns[-1]
for nm,d in (('old',o),('new',new)):
    print(nm,'fitted exponent between n=%d and n=%d: %.2f'%(a,b,math.log(d[b]/d[a])/math.log(b/a)))
