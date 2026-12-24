"""Outward decimal enclosures of the six attained-supremum excesses."""
from decimal import Decimal, localcontext, ROUND_FLOOR, ROUND_CEILING
from fractions import Fraction as F
from pathlib import Path
import json
import independent as v

def decimal_interval(lo,hi):
    out = []
    for value, rounding in ((lo,ROUND_FLOOR),(hi,ROUND_CEILING)):
        with localcontext() as ctx:
            ctx.prec,ctx.rounding = 10,rounding
            out.append(str(Decimal(value.numerator)/Decimal(value.denominator)))
    assert F(out[0]) <= lo <= hi <= F(out[1])
    return out

rows = []
classes = json.loads((v.BASE/'twocycle/cert16.json').read_text())['classes']
corrected = {(r['class'],r['shift']) for r in json.loads(Path('independent_chains.json').read_text()) if r['left']['kind']=='above'}
for c in classes:
    if not any(w==c['w'] for w,k in corrected):
        continue
    m,ys,ls = v.spectral_data(c)
    for direction in c['dirs']:
        vi,vj,bridge = direction['i'],direction['j'],direction['c']
        i,j = c['vs'].index(vi),c['vs'].index(vj)
        for s in direction['shifts']:
            k = s['k']
            if (c['w'],k) not in corrected:
                continue
            terminal = [m.t if k and r>=k else v.ONE for r in range(m.p)]
            la,ha,ra = v.excess_bound(m,m.unit((k-1)%16),s['ua'],vi,bridge,ys[i],ls[i],ls[j])
            lb,hb,rb = v.excess_bound(m.T(),terminal,s['ub'][::-1],vj[::-1],bridge[::-1],ls[j],ys[j],ys[i])
            row = {'w':c['w'][k:]+c['w'][:k], 'r_start':ra,'r_end':rb,
                   'delta_start':decimal_interval(la,ha),'delta_end':decimal_interval(lb,hb)}
            rows.append(row)
            print(json.dumps(row),flush=True)
assert len(rows)==6
Path('certified_numbers.json').write_text(json.dumps(rows,indent=2))
