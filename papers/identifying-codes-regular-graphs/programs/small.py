"""d=n-2 and d=n-3: explicit codes (complement = matching, or cycles).  Also the exceptional case (ID,4,8) and the table of parity exceptions."""
import sys,itertools
sys.path.insert(0,'programs')
from build import least,valid
from pred import pred
def comp(n,Z):
    Z=set(map(frozenset,Z));return [(a,b) for a,b in itertools.combinations(range(n),2) if frozenset((a,b)) not in Z]
def relabel(n,Z,S):
    p={v:i for i,v in enumerate(sorted(S)+[v for v in range(n) if v not in S])};return [(p[a],p[b]) for a,b in Z]
def cyc(vs):return [(vs[i],vs[(i+1)%len(vs)]) for i in range(len(vs))]
def zeros(L,two):        # non-detectors on the distance-2 cycle: zero runs of length 1 (one of length 2 if two), one-runs >= 2
    if two and L>=4:
        z=(L+2)//3;return [0,1]+[1+3*i for i in range(1,z-1)]
    return [3*i for i in range(L//3)] if L>=3 else []
def id2(n):
    cs=[list(range(n))] if n%2 else [list(range(n-3)),list(range(n-3,n))]
    Z=[];N=set()
    for i,c in enumerate(cs):
        L=len(c);Z+=cyc(c)
        for k in zeros(L,i==0):N.add(c[(2*k)%L])
    return Z,[v for v in range(n) if v not in N]
def ld2(n):
    if n==6:return cyc(list(range(6))),[0,1,2]
    q,r=divmod(n-1,5);w='axPxa'*q+['','x','xa','xPx','axPx'][r]+'o'
    return cyc(list(range(n))),[i for i,c in enumerate(w) if c=='x']
bad=c=0
for n in range(5,int(sys.argv[1])+1):
    for D in(1,2):
        d=n-1-D
        if d<3 or n*D%2:continue
        for k in('ID','LD'):
            if D==1:Z=[(i,i+1) for i in range(0,n,2)];S=list(range(n-1)) if k=='ID' else list(range(0,n,2))
            else:Z,S=(id2 if k=='ID' else ld2)(n)
            s=len(S);c+=1
            f=(n-1 if k=='ID' else n//2) if D==1 else (-(-2*(n-1)//3) if k=='ID' else 3 if n==6 else -(-2*(n-1)//5))
            if not(s==f==least(k,D,n,True)[0]==pred(k,d,n) and valid(k,d,n,s,comp(n,relabel(n,Z,S)))):bad+=1;print('BAD',k,D,n,s,f,pred(k,d,n))
print('small complement degree: cases',c,'bad',bad)
g=[l.split() for l in open('data/id_4_8.txt')][0];E=[tuple(map(int,e.split('-'))) for e in g[5:]]
print('ID d=4 n=8 explicit code with 4 detectors valid:',valid('ID',4,8,4,E),' control, 3 detectors:',valid('ID',4,8,3,E))
ex=[]
for s in(3,5,7):
    n=2**s+s-1
    for d in range(3,n-1):
        if n*d%2:continue
        D=n-1-d if 2*d>n-1 else d;dense=2*d>n-1
        from build import mincounts
        m=n-s-dense;lo=sum(a*b for a,b in mincounts(s,m,1).items())
        if lo<=D*s and pred('LD',d,n)!=s:ex.append((d,n,s,pred('LD',d,n)))
print('parity exceptions (d,n,s,true):',ex)
