"""Lower bound L(d) for n0(d): the least admissible number above the largest admissible n for which the counting bound excludes a code of size F(d,n).
Checks: the shape for 3<=d<5000, the window output, the exceptional d, and the published values for d=3,4,5."""
import re,sys
from lower import F,N
from exc import excluded
def L(k,d):
    n=N(k,d)
    while not excluded(k,d,*F(k,d,n)):
        n-=1+d%2
        if n<=d:return None
    m=n+1
    while m*d%2:m+=1
    return m
f=0
KNOWN={'ERR':{3:8,4:13,5:16},'DET':{3:10,4:11,5:20}}
for k in('ERR','DET'):
    sp=[d for d in range(3,5000) if not excluded(k,d,*F(k,d,N(k,d)))]
    print(k,'d<5000 where n=N(d) is not excluded:',sp)
    for d,v in KNOWN[k].items():
        l=L(k,d);print(k,'d',d,'bound',l,'published n0',v);f|=l is not None and l>v
    # nothing above N(d) is excluded (so the bound cannot be better)
    for d in range(3,120):
        for n in range(N(k,d)+1,N(k,d)+200):
            if n*d%2==0 and n>d+1 and excluded(k,d,*F(k,d,n)):print('excluded above N',k,d,n);f=1
    w={}
    for l in open(sys.argv[1]+'/win_%s.txt'%k):
        m=re.match(r'(\w+) (\d+) N (\d+) .* missing (\[.*\])',l);assert m[1]==k and int(m[3])==N(k,int(m[2]));w[int(m[2])]=m[4]=='[]'
    e={}
    for l in open(sys.argv[1]+'/exc_%s.txt'%k):
        m=re.match(r'(\w+) (\d+) (.*)',l);r=eval(m[3]);e[int(m[2])]=r[-1][3]=='EXCLUDED' and all(x[3]=='attained' for x in r[:-1])
    D=max(w);ok=sorted(w)==list(range(6,D+1)) and all(w.values()) and all(e.get(d) for d in sp if d>=6);f|=not ok
    print(k,'n0(d)=L(d) for 6 <=d<=',D,ok);print(k,'values',[(d,L(k,d)) for d in range(6,D+1)])
sys.exit(f)
