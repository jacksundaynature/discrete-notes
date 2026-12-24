"""Outward-rounded audit of the submitted list of constant comparisons."""
from pathlib import Path
from interval_audit import I, DN, UP

def power(a,n):
    assert isinstance(n,int) and n>=0
    out=I(1)
    for _ in range(n): out=out*a
    return out
I.__pow__=power
source=Path(__file__).with_name('consts18.py').read_text()
source=source[source.index('ln=lambda'):source.index('R.sort();')]
source=source.replace('D(t).ln()','D(t).log()')
start=source.index("pi=q('")
end=source.index('\n',start)
source=source[:start]+'pi=I.ends(DN.const_pi(),UP.const_pi())'+source[end:]
scope={'D':I,'I':I,'DN':DN,'UP':UP,'R':[]}
exec(source,scope)
R=scope['R']
assert len(R)==65
assert all(v.lo>I('0.000001').hi for v,_ in R)
print('CONSTANTS CERTIFIED',len(R),'minimum lower endpoint',min((v.lo,name) for v,name in R))
for v,name in R: print(name,v.lo,v.hi)
