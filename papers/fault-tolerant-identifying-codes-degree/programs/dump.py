import sys,json
sys.path.insert(0,'programs')
from build import *
out=[]
for d in range(3,int(sys.argv[1])+1):
    for kind,f,start,step in (('RED',red,max(d+1,8),2),('DET',det,12,12),('ERR',err,12,12)):
        g=start
        while g<=2000:
            try:r=f(d,g)
            except AssertionError:r=None
            if r and simple_regular(r[0],d) and valid(r[0],set(range(r[1])),kind) and connected(r[0]):break
            r=None;g+=step
        if not r:print('none',kind,d);continue
        adj,s=r;out.append(dict(kind=kind,d=d,n=len(adj),s=s,edges=[[u,v] for u in range(len(adj)) for v in adj[u] if u<v]))
json.dump(out,open('data/extremal.json','w'),separators=(',',':'));print(len(out),'graphs, largest n',max(x['n'] for x in out))
