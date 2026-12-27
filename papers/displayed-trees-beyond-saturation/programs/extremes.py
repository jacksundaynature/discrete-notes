"""Keep actual subtrees at the two surviving sites in the extreme blocks."""
from itertools import product
from witness import read

def join(x,y):
    if not x or not y:
        return x or y
    return '('+min(x,y)+max(x,y)+')'

def keep(t,allow):
    if type(t)==str:
        return t if t in allow else ''
    return join(keep(t[0],allow),keep(t[1],allow))

def switched(pair,letters):
    result=set()
    for bits in product(range(2),repeat=len(letters)):
        arms=[{x for x,b in zip(letters,bits) if b==k} for k in range(2)]
        result.add(join(*(keep(t,s) for t,s in zip(pair,arms))))
    return result

def replace(t,x,y):
    if type(t)==str:
        return y if t==x else t
    return tuple(replace(v,x,y) for v in t)

P=tuple(map(read,['((a(bc))((de)(fg)))','((a(bd))((cf)(eg)))']))
W=tuple(map(read,['((a(bc))(d(e(fg))))','((a(be))(((cd)f)g))']))
H=P
for i in 'hijklm':
    H=tuple(replace(t,'a',('a',i)) for t in H)
pure=[keep(t,'abcdefghijklm').upper() for t in H]
assert pure[0]!=pure[1]
def put(word,x,block):
    return keep(replace(read(word),x,read(block)),set(word+block))

a={put(s,'f',pure[0]) for s in switched(W,'abcdef')}
b={put(s,'g',pure[1]) for s in switched(W,'abcdeg')}
print('18 extreme sizes and intersection',len(a),len(b),len(a&b))
assert len(a|b)==126 and not a&b
top=switched(P,'abcdefg')
pruned=switched(P,'abcdef')
def childcodes(portset):
    return [s.translate(str.maketrans('abcdef','rstuvw')) for s in portset]
def blocks(X,Y):
    first={put(put(s,'g',X),'a',t) for s in top for t in childcodes(pruned)}
    second={put(s,'a',put(t,'g',Y)) for s in pruned for t in childcodes(top)}
    print('24 extreme sizes, intersection, union',len(first),len(second),len(first&second),len(first|second))
    return len(first|second)
assert blocks(*pure)==16128
assert blocks('Z','Z')==16124
print('collapsed pure clades rejected')
