from math import comb, lcm
from itertools import combinations
import sys

def require(test):
    if not test:
        raise ValueError("failed comparison")

def check(table):
    rows = {}
    with open(table) as f:
        for line in f:
            n, d, x, den, mult = map(int, line.split())
            rows[n] = d, x, den, mult
    require(list(rows) == list(range(1, len(rows)+1)))
    L = 1
    for n in range(1, 11):
        L = lcm(L, 2*n-2 or 1, 2*n-1)
        r = 2*n-2
        candidates = []
        while n > 1 and comb(r, n-1) <= L//(2*n-1):
            c = [comb(r, k) for k in range(r//2+1)]
            candidates.extend((lcm(*(c[k] for k in S)), S[-1]+1-n)
                              for S in combinations(range(len(c)), n))
            r += 1
        d,x,den,mult = rows[n]
        require((L*mult//den, d) == (min(candidates) if candidates else (1,0)))
    print("Direct subset minima through 10 agree")
    require([n for n in range(1,42) if rows[n][0]] == [15,23,24,36,41])
    require(rows[41][0] == 3)
    print("Source transitions through 41 agree")
    require(len(rows)==30000)
    if len(rows) == 30000:
        ds = [d for d,x,den,mult in rows.values()]
        require(sum(ds)==52262 and ds.count(0)==16358 and max(ds)==42)
        require([n for n in rows if rows[n][0]==42]==[18829,18830,18831])
        for d in (1,2,3,5,10,15,20,25,30,35,40,42):
            print("at least", d, sum(v>=d for v in ds))
        for n in range(1,30001,5000):
            print(n, n+4999, sum(v>0 for v in ds[n-1:n+4999]))
        print("sum",sum(ds))
        for pos in (True,False):
            runs = []
            start = 1
            for i,v in enumerate(ds+[0],1):
                if i>len(ds) or (v>0)!=pos:
                    runs.append((i-start,start,i-1))
                    start=i+1
            print("positive" if pos else "zero",max(runs))
        high = 0
        for n,(d,x,den,mult) in rows.items():
            if d>high:
                print("record",n,d,x)
                high=d
        require(rows[1158][0]==0 and rows[5025][0]==2)
        print("Local-to-global control",rows[1158][:2],rows[5025][:2])

if __name__ == "__main__":
    check(sys.argv[1])
