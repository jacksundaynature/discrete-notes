"""Table of Theorem 3 for small n (data/minima.json: 45 cases with d=4,5).
usage: minima.py EXACT BRUTE    (the compiled programs exact.cpp and brute.cpp)
1. every code in the file is checked from the definitions; as a control the same code with one detector less must fail.
2. EXACT shows that no code with one detector less exists (or no code at all, if the file has none).
3. BRUTE finds the same least sizes for n<=10 from all regular graphs, without theory."""
import json,os,subprocess,sys,itertools
sys.path.insert(0,os.path.dirname(os.path.abspath(__file__)))
from val import f
def valid(kind,d,n,s,E):
    N=[{v} for v in range(n)]
    if len(set(map(frozenset,E)))!=len(E):return False
    for u,v in E:
        if u==v or not(0<=u<n and 0<=v<n):return False
        N[u].add(v);N[v].add(u)
    if any(len(a)!=d+1 for a in N):return False
    X=[{v for v in a if v<s} for a in N];lo=3 if kind=='ERR' else 2
    if any(len(a)<lo for a in X):return False
    return all((max(len(a-b),len(b-a))>=2) if kind=='DET' else len(a^b)>=lo for a,b in itertools.combinations(X,2))
if __name__=='__main__':
    L=json.load(open(os.path.join(os.path.dirname(os.path.abspath(__file__)),'..','data','minima.json')))
    bad=0;c=0;M={}
    want=[(k,4,n) for k in('RED','DET','ERR') for n in range(5,13)]+[(k,5,n) for k in('RED','DET','ERR') for n in range(6,19,2)]
    bad+=sorted((x['kind'],x['d'],x['n']) for x in L)!=sorted(want)
    for x in L:
        k,d,n,s=x['kind'],x['d'],x['n'],x['minimum'];M[k,d,n]=s;bad+=x['formula']!=f(k,d,n)
        if s:c+=1;bad+=not valid(k,d,n,s,x['edges']);bad+=valid(k,d,n,s-1,x['edges'])
        o=subprocess.run([sys.argv[1],str(d),str(s-1 if s else n),k,str(n)],capture_output=True,text=True,check=True).stdout
        bad+=not o.startswith('%s d %d n %d s %d NONE'%(k,d,n,s-1 if s else n))
    print('small cases',len(L),'codes verified',c)
    b=0
    for d,ns in((4,range(5,11)),(5,(6,8,10))):
        for n in ns:
            w=subprocess.run([sys.argv[2],str(d),str(n)],capture_output=True,text=True,check=True).stdout.split();i=w.index('sizes')+1
            for k,v in zip(w[i::2],w[i+1::2]):b+=1;bad+=v!=str(M[k,d,n] or 'none')
    bad+=b!=27
    for k in('RED','DET','ERR'):
        for d in(4,5):print(k,'d=%d'%d,' '.join('%d:%s'%(n,M[a,e,n] or '-') for a,e,n in want if (a,e)==(k,d)))
    print('compared with all regular graphs',b,'problems',bad);sys.exit(bad>0)
