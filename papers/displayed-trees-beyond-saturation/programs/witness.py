"""Switch an adjacency list. Record every nontrivial leaf cluster."""
from collections import Counter,defaultdict
from itertools import product

def read(s):
    stack=[]
    for c in s:
        if c=='(':
            continue
        if c==')':
            b=stack.pop()
            a=stack.pop()
            stack.append((a,b))
        else:
            stack.append(c)
    assert len(stack)==1
    return stack.pop()

def build(top,sub,labels):
    edges=defaultdict(list)
    parents=defaultdict(list)
    counter=0
    def add(x,y):
        edges[x].append(y)
        parents[y].append(x)
    def grow(t):
        nonlocal counter
        if isinstance(t,str):
            return t
        counter+=1
        v=counter
        for c in t:
            add(v,grow(c))
        return v
    root=grow(top)
    for x in labels:
        add(x,grow(sub.get(x,x.upper())))
    def check(v):
        assert len(set(edges[v]))==len(edges[v])
        assert (len(parents[v]),len(edges[v]))==(
            (0,2) if v==root else (2,1) if v in set(labels) else
            (1,2) if isinstance(v,int) else (1,0))
    todo=[root]
    visited=set()
    while todo:
        v=todo.pop()
        check(v)
        assert all(u in visited for u in parents[v])
        visited.add(v)
        todo.extend(w for w in edges[v] if all(u in visited for u in parents[w]))
    assert visited==set(edges)|set(parents)
    assert sum(not edges[v] for v in visited)==len(labels)-1
    return root,edges,parents

def fibres(top,sub,labels):
    root,edges,parents=build(top,sub,labels)
    result=defaultdict(list)
    def descend(v):
        if not edges[v]:
            return frozenset([v])
        active=[descend(x) for x in edges[v] if choice.get(x,v)==v]
        union=frozenset().union(*active)
        if sum(bool(x) for x in active)==2:
            clusters.add(union)
        return union
    for bits in product(range(2),repeat=len(labels)):
        choice={x:parents[x][i] for x,i in zip(labels,bits)}
        clusters=set()
        leaves=descend(root)
        assert len(leaves)==len(labels)-1 and len(clusters)==len(leaves)-1
        result[frozenset(clusters)].append(''.join(map(str,bits)))
    return result

def reject(f):
    try:
        f()
    except AssertionError:
        return
    raise RuntimeError('false control passed')

def claim(x,y):
    assert x==y

def caterpillar(s):
    t=s[-1]
    for a in s[:-1][::-1]:
        t=(a,t)
    return t

if __name__=='__main__':
    abc='abcdefghij'
    source=fibres(caterpillar('zabcdefgz'),{'z':caterpillar('cbafedg')},'zabcdefg')
    print('Figure 9',len(source))
    assert len(source)==231
    U,V=map(read,['(a(b(c(de))))','((((ab)c)d)e)'])
    def upper(u):
        return (((('p','z'),'q'),u),('p',('q','z')))
    for m,count in enumerate([244,501,1014,2038,4086,8182],5):
        if m==6:
            U,V=map(read,['(a(b(c(d(ef)))))','(((ab)c)((de)f))'])
        if m==7:
            U,V=map(read,['((((cf)e)g)((ab)d))','((((cg)b)e)((df)a))'])
        if m>7:
            def attach(t,x):
                if type(t)==str:
                    return (x,abc[m-1]) if t==x else t
                return tuple(attach(v,x) for v in t)
            U,V=attach(U,'d'),attach(V,'a')
        names='pqz'+abc[:m]
        f=fibres(upper(U),{'z':V},names)
        print('n',m+2,'displays',len(f),'fibres',sorted(Counter(map(len,f.values())).items()))
        assert len(f)==count
        if m==5:
            for block in sorted(f.values()):
                if len(block)>1:
                    print(*block)
            reject(lambda:claim(len(f),245))
            reject(lambda:build(upper(U),{'z':('a','b')},names))
            other=fibres(upper(U),{'z':U},names)
            print('equal arms',len(other))
            assert len(other)==197
            reject(lambda:claim(len(other),244))
    print('rejected inflated count, missing parents and equal-arm control')
