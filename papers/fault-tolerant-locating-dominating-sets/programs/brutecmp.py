import sys
sys.path.insert(0,'programs')
from F import F
c=v=e=0;t=[]
for l in open(sys.argv[1]):
    w=l.split();d,n=int(w[1]),int(w[3])
    for k in('RED','DET','ERR'):
        x=w[w.index(k)+1];c+=1
        if x=='none':continue
        v+=int(x)<F(k,d,n);e+=int(x)==F(k,d,n)
        if int(x)==F(k,d,n):t.append((k,d,n))
print('exhaustive: values',c,'below the bound',v,'equal',e,t)
