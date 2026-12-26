# finds R_{2,n}-acceptable graphs for n=10,12 at random (check of the even cases quoted from the source paper)
import random,sys,itertools
sys.path.insert(0,sys.argv[1]);import verify as V
random.seed(4)
for n in(10,12):
    for tr in range(200000):
        E=[tuple(e) for e in V.prism];
        for v in range(6,n):
            e=random.choice(E);w=random.choice([x for x in range(v) if x not in e]);E.remove(e);E+=[(e[0],v),(e[1],v),(w,v)]
        d=[sum(v in e for e in E) for v in range(n)]
        if min(d)<3 or n-2 in d or any(abs(a-b)==1 for a in d for b in d):continue
        S=[frozenset(e) for e in E]
        if any(sum(e<=set(W) for e in S)>2*k-4 for k in range(4,n) for W in itertools.combinations(range(n),k)):continue
        print(sorted(tuple(sorted(e)) for e in E));V.test('found',E,2,n);break
