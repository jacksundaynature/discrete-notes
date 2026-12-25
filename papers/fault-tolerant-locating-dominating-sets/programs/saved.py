import sys
sys.path.insert(0,'programs')
from F import F
from construct import valid
c=b=l=0;seen=set()
for x in open('data/found.txt'):
    w=x.split();k,d,n,s=w[1],int(w[2]),int(w[3]),int(w[4]);E=[tuple(map(int,e.split('-'))) for e in w[5:]]
    c+=1;b+=not(valid(k,d,n,s,E) and s==F(k,d,n)) or (k,d,n) in seen;seen.add((k,d,n));l+=valid(k,d,n,s-1,E)
print('saved sets: cases',c,'bad',b,'still valid with one detector less',l)
