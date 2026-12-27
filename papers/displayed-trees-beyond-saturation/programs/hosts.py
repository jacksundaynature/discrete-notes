"""Count rooted trees by their families of nonsingleton clusters."""
from itertools import combinations
from functools import lru_cache

@lru_cache(None)
def trees(s):
    if len(s)==1:
        return [s]
    out=[]
    for k in range(len(s)-1):
        for v in combinations(s[1:],k):
            left=s[0]+''.join(v)
            right=''.join(x for x in s if x not in left)
            out.extend((a,b) for a in trees(left) for b in trees(right))
    return out

def cut(t,S):
    if type(t)==str:
        return (t if t in S else '',())
    a,l=cut(t[0],S)
    b,r=cut(t[1],S)
    if not a or not b:
        return (a,l) if a else (b,r)
    both=''.join(sorted(a+b))
    return both,l+r+(both,)

def outputs(u,v,s):
    parts=[]
    for t in [u,v]:
        parts.append([cut(t,{x for i,x in enumerate(s) if m>>i&1})[1]
                      for m in range(1<<len(s))])
    return {frozenset(a+b+(s,)) for a,b in zip(parts[0],reversed(parts[1]))}

def rename(f,x):
    return {frozenset(''.join(sorted(c.replace(x,'H'))) for c in t) for t in f}

def main():
    X='abcdefg'
    left=[(('a',('b','c')),('d',('e',('f','g')))),
          (('a',('b','c')),(('d','e'),('f','g')))]
    counts=[]
    sums=[]
    record=0
    for u in left:
        for triple in combinations(X,3):
            for a in trees(''.join(triple)):
                for b in trees(''.join(x for x in X if x not in triple)):
                    v=(a,b)
                    if len(outputs(u,v,X))<128:
                        continue
                    deletions={x:outputs(u,v,X.replace(x,'')) for x in X}
                    for i,j in combinations(X,2):
                        one=rename(deletions[i],j)
                        two=rename(deletions[j],i)
                        counts.append(len(one|two))
                        size=len(one)+len(two)
                        sums.append(size)
                        if size>record:
                            print('new sum',size,u,v,i,j)
                            record=size
                        if u==left[0] and v==( ('a',('b','e')), (('c',('d','f')),'g')) and i+j=='af':
                            print('example',len(one),len(two),len(one&two),len(one|two))
                            assert len(one|two)==109
    print('marked cases / max / frequency',len(counts),max(counts),counts.count(109))
    print('sum distribution',[(k,sums.count(k)) for k in sorted(set(sums))])
    assert max(sums)==126 and sums.count(126)==208
    W=(('a',('b','e')),((('c','d'),'f'),'g'))
    nw=[len(outputs(left[0],W,s)) for s in [X,'abcdeg','abcdef']]
    print('two-port host',nw)
    assert nw==[128,63,63]
    assert (len(counts),max(counts),counts.count(109))==(10080,109,64)

    L=(('a',('b','c')),(('d','e'),('f','g')))
    R=(('a',('b','d')),(('c','f'),('e','g')))
    print('host',len(outputs(L,R,X)),'deleting a to g',
          [len(outputs(L,R,X.replace(x,''))) for x in X])
    assert len(outputs(L,R,X))==128 and len(outputs(L,R,'abcdef'))==63
    assert len(outputs(L,R,'acdefg'))!=63
    def expand(t,x):
        if type(t)==str:
            return (t,x) if t=='a' else t
        return tuple(expand(u,x) for u in t)
    for x in 'hijklm':
        L,R=expand(L,x),expand(R,x)
        X+=x
    assert len(outputs(L,R,X))==8192
    print('extended pair',len(outputs(L,R,X)))
    assert cut(L,X)[1]!=cut(R,X)[1]
    for q in range(2,5):
        value=8190*128**(q-1)+126*128**(q-2)
        assert value==2**(7*q+6)-130*128**(q-2)
        print('n, displays',6*q+6,value)
    for K in range(2,13,2):
        assert (2*K+1)*(2048-13)*32>65*K*2048
        q=2*K-1+(K+4)//6
        assert 6*(q+1-2*K)+1>=K
        print('K, q minimum, first n',K,q,6*q+1+(12-K)//2)
    for j,loss in enumerate([0,13,13,5,5,2,1]):
        if j:
            assert loss*2**(20-(14-j))>780
    for k,cap in enumerate([128,63,30,11,3,1,1,1]):
        power=min(k,6)
        assert cap*128**power<=128*63**power
    assert 6*(24+1-24)+1<12
    print('integer bounds passed; q=24, K=12 fails the terminal capacity test')

if __name__=='__main__':
    main()
