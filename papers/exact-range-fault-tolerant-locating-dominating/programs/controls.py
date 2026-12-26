"""broken inputs for `good`: every condition must be able to fail"""
import sys
from base import system,good
s,k=16,6;C=system(s,k,0);assert good(s,k,0,C);bad=[]
bad.append((k,0,C[:-1]))                                            # one trace missing (degrees)
a=[list(q) for q in C];i=next(i for i in range(1,len(a)) if a[0][0] in a[i]);x=a[0][1];y=next(v for v in a[i] if v!=a[0][0]);j=next(j for j in range(len(a)) if x in a[j] and j not in(0,i) and y not in a[j]);a[i][a[i].index(y)]=x;a[j][a[j].index(x)]=y
bad.append((k,0,a))                                                 # sizes and degrees kept, a pair repeated
def par(q):                                                         # sizes and degrees kept, a pair {u-1,u+1} inside a triple
    for i in range(len(C)):
        for p in C[i]:
            m=(p+2)%s
            for z in C[i]:
                if z in(p,m) or m in C[i]:continue
                for j in range(len(C)):
                    if m in C[j] and z not in C[j] and j!=i:
                        a=[list(q) for q in C];a[i][a[i].index(z)]=m;a[j][a[j].index(m)]=z;S=[set(q) for q in a]
                        if all(len(S[x]&S[y])<2 for x in range(len(S)) for y in range(x)):return a
b=par(C);bad.append((k,0,b if b else [list(q) for q in C]+[[0,2,5]]))
bad.append((k,1,C))                                                 # wrong delta
bad.append((k+1,4,C+[[0,1,2,3],[4,5,6,7],[8,9,10,11],[12,13,14,15]]))   # a set {u-1,u,u+1,x}
print('controls',sum(not good(s,kk,dd,c) for kk,dd,c in bad),'of',len(bad),'rejected');print('pair at distance 2 with everything else intact:',b is not None);sys.exit(b is None or any(good(s,kk,dd,c) for kk,dd,c in bad))
