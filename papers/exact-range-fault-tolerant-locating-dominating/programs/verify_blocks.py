"""The block certificates against the definition: every block is placed into a whole graph H (ic.graph) at its real position; degrees from H and the special pairs, forbidden pairs from H."""
import json,sys
from ic import graph,KIND,CERT
from itertools import combinations
fail=0;FAR={}
for k,(A,D,d0,C,u) in KIND.items():
    ok=0;ctl=0
    q=(lambda d:6*d+7) if k=='DET:IC' else (lambda d:5*d+3)
    want={(r,0,L,0,0) for r in range(3) for L in (A,A+u)}|{(r,1,L,e,z) for r in range(3) for e in range(3 if u==9 else 5) for z in range(2 if u==9 else 1) for L in range(A+u+1,A+2*u+1) if (L+e)%(3 if u==9 else 5)==0}
    assert want==set(CERT[k])
    for (r,first,L,e,single),(B,W) in CERT[k].items():
        g=[]
        for s in range(20*u,20*u+4*u):                         # all s and slacks with the same e, single and residue
            for delta in range(0,10 if u==15 else 12):
                if u==9 and (delta%2!=s%2 or (delta-3*(s%2))<0) or u==15 and delta-5*(delta%2)<0:continue
                e1=((delta-3*(s%2))//2)%3 if u==9 else ((delta-5*(delta%2))//2)%5
                if (s+e1)%(3 if u==9 else 5):continue
                E,SP,ee,zz=graph(k,s,delta)
                f=A+u+1+(s-A-u-1)%u
                if first and (ee,zz,f)!=(e,single,L):continue
                g.append((s,E,SP,0 if first else f,0 if first else f+u*((s-f)//u-(L//u))))
        assert g
        good=True;c2=False
        for s,E,SP,*pos in g[:6]:
            nb=[set() for _ in range(s)]
            for a,b in E:nb[a].add(b);nb[b].add(a)
            fb=[set(nb[v]).union(*[nb[w] for w in nb[v]])-{v} for v in range(s)];sp=[0]*s
            for a,b in SP:fb[a].add(b);fb[b].add(a);sp[a]+=1;sp[b]+=1
            far=max(min(abs(a-b),s-abs(a-b)) for a in range(s) for b in fb[a]);good&=far<D;FAR[k]=max(FAR.get(k,0),far)
            def test(B):
                for p in pos:
                    c=[0]*L;seen=set()
                    for t in B:
                        for x,y in combinations(sorted(t),2):
                            if x==y or (x,y) in seen or p+y in fb[p+x] or not 0<=x<y<L or y-x>=D:return False    # new: span < D
                            seen.add((x,y))
                        for x in t:c[x]+=1
                    for x in W:c[x]+=1
                    if c!=[3-len(nb[p+x])-sp[p+x]+r for x in range(L)]:return False    # g(u)-3t = d-deg-sp-(d-3-r)
                return True
            good&=test(B) and len(W)<=2
            if B:t=[list(x) for x in B];t[0]=[t[0][0],t[0][1],next(x for x in range(L) if x not in t[0])];c2=not test(t)
            else:c2=True
        ok+=good;ctl+=c2
    print('blocks',k,'D',D,'largest cyclic distance of a forbidden pair',FAR[k],'types',len(CERT[k]),'ok',ok,'controls rejected',ctl,flush=True);fail|=not ok==ctl==len(CERT[k])
sys.exit(fail)
