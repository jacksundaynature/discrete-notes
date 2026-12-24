"""tries to refute Lemma 9 and Lemma 10, and single steps of their proofs, on all codes in data/"""
import json,os,sys
here=os.path.dirname(os.path.abspath(__file__));sys.path.insert(0,here)
from val import P
L=[(x['kind'],x['d'],x['n'],x['s'],x['edges']) for x in json.load(open(here+'/../data/graphs.json'))]
L+=[(x['kind'],x['d'],x['n'],x['minimum'],x['edges']) for x in json.load(open(here+'/../data/minima.json')) if x['minimum']]
bad=red=oth=0
for k,d,n,s,E in L:
    p,q=P[k](d);dl=q*s-p*n;N=[{v} for v in range(n)]
    for u,v in E:N[u].add(v);N[v].add(u)
    X=[frozenset(x for x in a if x<s) for a in N];nd=X[s:]
    if k=='RED':
        red+=1;g=[len(a)-1 for a in X[:s]];H=[(u,v) for u,v in E if u<s and v<s]
        R=4*len(H)-3*s;I=sum(g[u]>=3 and g[v]>=3 for u,v in H);x=sum(len(a)-2 for a in nd);two=sum(len(a)==2 for a in nd)
        bad+=not(dl==2*x+R and 2*I<=R and two<=s*(s-1)//2-len(H)+I and 2*s*(d+1-s)<=3*dl)
    elif dl<2*q:
        oth+=1;x=sum(max(len(a)-3,0) for a in nd);three=[a for a in nd if len(a)==3];n2=sum(len(a)==2 for a in X)
        bad+=not((6 if k=='DET' else 5)*x<=dl and 2*n2<=s and 6*len(three)<=s*(s-1) and len(three)>=n-s-x-n2)
        bad+=not(q*(s-8)<3*s*(s+8) if k=='DET' else 2*q*(s-8)<5*s*(s+5))
print('RED codes',red,'other codes with slack < 2q',oth,'violations',bad);sys.exit(bad>0)
