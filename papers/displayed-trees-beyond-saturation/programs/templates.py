"""Unordered templates. Ordinary slots are anonymous until final pairing."""
from itertools import combinations, product
from functools import lru_cache

def join(a,b):
    if not a or not b:
        return a or b
    return '(' + min(a,b) + max(a,b) + ')'

@lru_cache(None)
def alltrees(t):
    if len(t)==1:
        return (t,)
    return tuple(sorted(set(splits_full(t))))

def splits_full(t):
    for i in range(1,len(t)//2+1):
        for sub in sorted(set(combinations(t,i))):
            other=list(t)
            for x in sub:
                other.remove(x)
            if i*2==len(t) and tuple(other)<sub:
                continue
            for u,v in product(alltrees(''.join(sub)),alltrees(''.join(other))):
                yield join(u,v)

def parse(t):
    it=iter(t)
    def rec():
        a=next(it)
        if a!='(':
            return a
        x,y=rec(),rec()
        assert next(it)==')'
        return x,y
    return rec()

def fmt(t):
    return t if isinstance(t,str) else join(fmt(t[0]),fmt(t[1]))

def insert(t):
    yield (t,'o')
    if type(t)==tuple:
        a,b=t
        for u in insert(a):
            yield (u,b)
        for u in insert(b):
            yield (a,u)

def number(s):
    letters=iter('abcdefghi')
    return ''.join(next(letters) if x=='o' else x for x in s)

def display(t,labels,fixed=''):
    def visit(u):
        if type(u)==tuple:
            return join(visit(u[0]),visit(u[1]))
        if u in labels:
            first=u not in seen
            seen.add(u)
            return u if first!=(u in second) else ''
        return u if u in fixed else ''
    ans=set()
    for mask in range(1<<len(labels)):
        second={x for i,x in enumerate(labels) if mask>>i&1}
        seen=set()
        ans.add(visit(t))
    return ans

def charge(s):
    fixed=number(s)
    letters='abcdefghi'[:s.count('o')]
    t=parse(fixed)
    total=0
    for size in range(len(letters)+1):
        for sub in combinations(letters,size):
            total+=8-len(display(t,'pqz',sub))
            if total>7:
                return total
    return total

def main():
    four=alltrees('aabbccdd')
    scores=[len(display(parse(s),'abcd')) for s in four]
    print('four paired',len(four),max(scores),scores.count(11))
    assert (len(four),max(scores),scores.count(11))==(11550,11,75)
    cores=alltrees('ppqqzz')
    sites=[sum(len(display(t,'pqz','o'))==8 for t in insert(parse(s))) for s in cores]
    print('cores, no site, two sites',len(cores),sites.count(0),sites.count(2))
    assert len(cores)==168 and sites.count(0)==165 and sites.count(2)==3
    for s,k in zip(cores,sites):
        if k:
            t=parse(s)
            assert all(sorted(fmt(x).strip('()').replace('(','').replace(')',''))==list('pqz') for x in t)
            assert all(len(display(u,'pqz','o'))==8 for u in [(('o',t[0]),t[1]),(t[0],('o',t[1]))])
            print('good',s)
    rooted=alltrees('oppqqzz')
    good=[display(parse(s),'pqz','o') for s in rooted]
    good=[f for f in good if len(f)==8]
    cherries=[sum('(pq)' in tree for tree in f) for f in good]
    print('fixed leaf: total, injective, minimum pq cherries',len(rooted),len(good),min(cherries))
    assert len(good)==6 and min(cherries)==2
    cur=set(cores)
    for i in range(7):
        if i:
            cur={fmt(u) for s in cur for u in insert(parse(s))}
        bycost={s:charge(s) for s in cur}
        cur={s for s,c in bycost.items() if c<=(6 if i==6 else 7)}
        print('slots',i,'budget 7,6',len(cur) if i<6 else '-',sum(c<=6 for c in bycost.values()))
        if i>=5:
            with open('upper%d'%i,'w') as out:
                for s in sorted(cur):
                    print(number(s),file=out)
    for i in range(4,8):
        with open('single%d'%i,'w') as out:
            for s in alltrees('o'*i+'zz'):
                print(number(s),file=out)
if __name__=='__main__':
    main()
