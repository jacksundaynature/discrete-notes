from fractions import Fraction as F
from pathlib import Path
import sys

def areas(n):
    path=Path(sys.argv[1])/f'area{n}.txt'
    lines=path.read_text().splitlines()
    assert len(lines)==5
    den=int(lines[0].split()[-1])
    assert den==10**11*(160 if n==2 else 224)*1024
    def interval(line,w):
        s,u=map(int,line.split())
        assert s>=0 and u>=0 and s+u<=w*den
        return F(u,den),w-F(s,den)
    return [interval(row,F(size,100)) for row,size in zip(lines[1:],(60,90,50,101))]
a,b=areas(2),areas(3)
def lower(v):return v.numerator*10**6//v.denominator
def upper(v):return -lower(-v)
for x in a,b:
    for lo,hi in x:
        print(lower(lo),upper(hi))
    print("total",lower(sum(l for l,h in x[:3])),upper(sum(h for l,h in x[:3])))
gap=a[1][0]-b[1][1]
below=b[0][1]
above=F(1,2)-a[2][0]
assert gap-below-above>F(118,100000)
assert a[3][0]>b[3][1]
print("uniform difference lower, millionths",lower(gap-below-above))
try:
    assert b[2][1]<F(4,1000)
except AssertionError:
    print("rejected inverted top band")
else:
    raise RuntimeError("control failed")
