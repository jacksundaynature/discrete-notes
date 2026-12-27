"""Check words from left to right, counting all starting states with multiplicities."""
from fractions import Fraction
from itertools import product
from math import gcd, lcm

def weights(a,b):
    n = len(a)
    rows = [[Fraction(2*(i==j) - (a[i]==j) - (b[i]==j)) for i in range(n)]
            + [Fraction(0)] for j in range(n-1)]
    rows.append([Fraction(1)]*(n+1))
    for i in range(n):
        pivot = next(j for j in range(i,n) if rows[j][i])
        rows[i], rows[pivot] = rows[pivot], rows[i]
        v = rows[i][i]
        rows[i] = [x/v for x in rows[i]]
        for j in range(n):
            if i != j:
                rows[j] = [x-rows[j][i]*y for x,y in zip(rows[j],rows[i])]
    scale = lcm(*(r[-1].denominator for r in rows))
    e = [int(r[-1]*scale) for r in rows]
    assert min(e)>0 and gcd(*e)==1
    for j in range(n):
        assert 2*e[j] == sum(e[i] for m in (a,b) for i in range(n) if m[i]==j)
    return e

def run(a,b,w):
    image = list(range(len(a)))
    for x in w:
        m = a if x=='a' else b
        image = [m[i] for i in image]
    return image

def check(a,b,s,length,bias,reset):
    n=len(a)
    assert len(b)==n and set(a+b)<=set(range(n))
    assert len(set(run(a,b,reset)))==1
    for i in range(n):
        seen={i}
        for _ in range(n-1):
            seen.update([m[j] for m in (a,b) for j in seen])
        assert len(seen)==n
    e=weights(a,b)
    assert n*sum(e[i] for i in s)-len(s)*sum(e)==bias
    for d in range(length+1):
        counts = [sum(t in s for t in run(a,b,w)) for w in product("ab",repeat=d)]
        if d<length:
            assert max(counts)<=len(s)
        else:
            assert max(counts)==len(s)+1
    print(n,e,bias,length,counts.count(len(s)+1))
    return e

print("n weights bias first_length extending_words_at_first_length")
s={0,1,3,8}
a=[8,3,4,0,2,7,6,5,0]
b=[0,0,6,4,5,5,2,1,5]
assert check(a,b,s,9,0,'bbabaaababaaabababb')==[6,2,1,1,1,8,1,4,3]
assert sum(x in s for x in run(a,b,'bbababbab'))==5
a2=[8,5,2,3,4,1,7,7,0,4]
b2=[0,1,6,4,2,9,3,5,7,8]
check(a2,b2,{4,6,7,9},10,0,'abbbababbbabababbbababa')
assert sum(x in {4,6,7,9} for x in run(a2,b2,'ababababab'))==5
for z in range(3,11):
    a=[5,2,0,4,3,0,7,6]+list(range(8,z+6))
    b=[0,0,6,3,1,3,3]+list(range(8,z+6))+[7]
    m=z-1
    reset='b'*m + ('a'+'b'*m+'b')*m + 'ababaaaba'+'b'*(2*m-1)+'ab'
    assert check(a,b,{0,1,2,5},9,8*(z-3),reset)==[6,2,1,8,4,3]+[1]*z
    assert sum(x in {0,1,2,5} for x in run(a,b,'bbababbab'))==5
    if z==4:
        assert 9==len(a)-1 and 8*(z-3)>0

# Original numbering, c=4, h=6, f=(6 2 4). Three inverse a steps
# move h back to h. The table is a control for the formula only.
a=[8,3,6,0,2,7,4,5,0]
b=[0,0,2,4,2,5,5,1,5]
pre={i for i,j in enumerate(run(a,b,"aaabab")) if j in s}
assert pre == {0,1,7,6}
assert all({i for i,j in enumerate(run(a,b,w)) if j in s} != {0,1,7,2}
           for d in range(7) for w in product("ab",repeat=d))
assert sum(j in s for j in run(a,b,"bbabab")) == 6
print("three-cycle: aaabab", sorted(pre), "no U+p through depth six, bbabab extends")

print("strict sign rejects equality, deadline rejects positive ten-state case")
