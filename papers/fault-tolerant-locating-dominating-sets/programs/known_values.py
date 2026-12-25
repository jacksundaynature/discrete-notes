import sys,itertools
sys.path.insert(0,'programs')
sys.dont_write_bytecode=True
from construct import valid
def mn(n,d,E,k):
    for s in range(1,n+1):
        for S in itertools.combinations(range(n),s):
            r=list(S)+[v for v in range(n) if v not in S];p={v:i for i,v in enumerate(r)}
            if valid(k,d,n,s,[(p[a],p[b]) for a,b in E]):return s
P=[(i,(i+1)%5) for i in range(5)]+[(i,i+5) for i in range(5)]+[(5+i,5+(i+2)%5) for i in range(5)]
C=[(i,(i+1)%8) for i in range(8)]
print('Petersen',[mn(10,3,P,k) for k in('RED','DET','ERR')],'C8',[mn(8,2,C,k) for k in('RED','DET','ERR')])
