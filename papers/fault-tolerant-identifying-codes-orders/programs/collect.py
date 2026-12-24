import json,glob
out={};fail=[]
for f in sorted(glob.glob('logs/c1.txt')+glob.glob('logs/d*.txt')):
    for l in open(f):
        w=l.split()
        if not w:continue
        k,d,n,s=w[1],int(w[2]),int(w[3]),int(w[4])
        if w[0]=='OK':out[k,d,n]=dict(kind=k,d=d,n=n,s=s,edges=[sorted(map(int,e.split('-'))) for e in w[5:]])
        else:fail.append((k,d,n,s))
json.dump([out[k] for k in sorted(out)],open('data/graphs.json','w'),separators=(',',':'));print(len(out),'graphs; not found:',fail)
