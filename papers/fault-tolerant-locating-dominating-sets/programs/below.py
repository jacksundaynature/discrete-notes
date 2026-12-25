"""Exact: no RED:LD of size F(d,n) just below the threshold.  All graphs H on s detectors (up to isomorphism) with min degree >= 1, all families of traces with >= 3 elements;
then the number of pairs still allowed is compared with the number needed.  Only necessary conditions are used, so 'impossible' is rigorous."""
import sys
from itertools import combinations as C,permutations,combinations_with_replacement as CR
sys.path.insert(0,'programs')
from F import F
def run(d,n,s):
    D=(d+1)*s-2*n;N=n-s;V=range(s);pos=[];tried=0
    if D<0:return 'negative slack',0
    allp=[frozenset(e) for e in C(V,2)];big={k:[frozenset(a) for a in C(V,k)] for k in range(3,s+1)}
    for e in range((s+1)//2,(s+D)//2+1):
        r=D-(2*e-s);H0={frozenset(h) for h in C(allp,e) if len(frozenset().union(*h))==s}
        while H0:
            h=next(iter(H0));nb=[frozenset(w for w in V if frozenset((v,w)) in h) for v in V]
            for p in permutations(V):H0.discard(frozenset(frozenset(p[x] for x in y) for y in h))
            for sizes in parts(r,s):                     # sizes-2 of the large traces
                def rec(i,ch):
                    nonlocal tried
                    if i==len(sizes):
                        tried+=1;free=0
                        for q in allp:
                            if any(len(q^a)<2 for a in ch) or any(not (q^nb[u])-{u} for u in V):continue
                            free+=1
                        if free>=N-len(ch):pos.append((sorted(map(sorted,h)),[sorted(a) for a in ch],free,N-len(ch)))
                        return
                    for a in big[sizes[i]+2]:
                        if i and sizes[i]==sizes[i-1] and sorted(a)<=sorted(ch[-1]):continue
                        if any(len(a^b)<2 for b in ch) or any(not (a^nb[u])-{u} for u in V):continue
                        rec(i+1,ch+[a])
                if len(sizes)<=N:rec(0,[])
    return pos,tried
def parts(r,s,m=None):
    m=min(r,s-2) if m is None else min(m,r)
    if r==0:yield ();return
    for x in range(m,0,-1):
        for y in parts(r-x,s,x):yield (x,)+y
if __name__=='__main__':
    for d,n in((4,12),(4,10),(5,14),(6,24),(7,26)):
        s=F('RED',d,n);p,t=run(d,n,s);print('d',d,'n',n,'s',s,'slack',(d+1)*s-2*n,'configurations',t,'not excluded',len(p),p[:1],flush=True)
    # the inequality of the proof: (sum of deg-1) + (edges of H with a leaf) >= (s+3)/2 for odd s
    for s in (3,5,7):
        E=list(C(range(s),2));m=None
        for k in range((s+1)//2,min(len(E),s+1)+1):
            for h in C(E,k):
                g=[0]*s
                for x,y in h:g[x]+=1;g[y]+=1
                if min(g)==0:continue
                v=2*k-s+sum(g[x]==1 or g[y]==1 for x,y in h);m=v if m is None else min(m,v)
        print('inequality s',s,'least value',m,'claimed',(s+3)//2)
    p,t=run(4,11,5);print('control d 4 n 11 s 5: not excluded',len(p))
    p,t=run(5,16,6);print('control d 5 n 16 s 6: not excluded',len(p))
