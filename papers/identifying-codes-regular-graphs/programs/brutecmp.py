import sys
sys.path.insert(0,'programs')
from pred import pred
c=b=0
for l in open(sys.argv[1]):
    w=l.split();d,n=int(w[1]),int(w[3]);t=(w[w.index('ID')+1],w[w.index('LD')+1])
    if d<3:continue
    for k,v in zip(('ID','LD'),t):c+=1;b+=str(pred(k,d,n)).lower()!=v
print('exhaustive: values',c,'different',b)
