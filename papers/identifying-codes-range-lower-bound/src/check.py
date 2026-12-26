"""Checks, on whole graphs, of the two slack identities and of the two lemmas (every code read is first re-checked from the definition)."""
import json,sys,itertools
def terms(kind,n,d,A,S):
    S=set(S);T=[(A[v]|{v})&S for v in range(n)];s=len(S);k={v:len(T[v])-1 for v in S}
    t=[]
    if kind=='ERR':
        t+=[5*(len(T[v])-3) for v in range(n) if v not in S]
        t+=[5*k[v]-12-sum(k[w]==2 for w in A[v]&S) for v in S if k[v]>=3]
        return (5*d+3)*s-15*n,t
    P=[T[v] for v in range(n) if len(T[v])==2]
    t+=[6*(len(T[v])-3) for v in range(n) if v not in S and len(T[v])>3]
    t+=[3*(s-2*len(P))]
    t+=[6*k[v]-14-2*sum(k[w]==1 for w in A[v]&S)-sum(k[w]==2 for w in A[v]&S) for v in S if k[v]>=3]
    return (6*d+7)*s-18*n,t
def valid(kind,n,A,S):
    S=set(S);T=[(A[v]|{v})&S for v in range(n)]
    if min(map(len,T))<(3 if kind=='ERR' else 2):return False
    return all((len(a^b)>=3) if kind=='ERR' else max(len(a-b),len(b-a))>=2 for a,b in itertools.combinations(T,2))
if __name__=='__main__':
    c={}
    for g in json.load(open(sys.argv[1])):
        n,d,k=g['n'],g['d'],g['kind'];A=[set() for _ in range(n)]
        for a,b in g['edges']:A[a].add(b);A[b].add(a)
        assert all(len(x)==d for x in A)
        if 'detectors' in g:cand=[g['detectors']]
        else:cand=[range(g['s'])]
        for S in cand:
            if not valid(k,n,A,S):c[k,'invalid']=c.get((k,'invalid'),0)+1;continue
            e,t=terms(k,n,d,A,S);s=len(S);assert e==sum(t) and min(t)>=0,(k,n,d,e,t)
            app=2*e<s if k=='ERR' else e<s
            assert not app or s>=(2*d+1 if k=='ERR' else 2*d),(k,n,d,s,e)
            key=(k,'ok','lemma applies' if app else 'not');c[key]=c.get(key,0)+1
    print(c)
