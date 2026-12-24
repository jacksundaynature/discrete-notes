"""Independent replay of saved original-coordinate one-cycle witnesses."""
from decimal import Decimal, localcontext
from fractions import Fraction as F
from pathlib import Path
import json
import time
import independent as v

def determinant(a):
    a = [row[:] for row in a]
    result = Decimal(1)
    for j in range(len(a)):
        pivot = max(range(j,len(a)), key=lambda i:abs(a[i][j]))
        if not a[pivot][j]:
            return Decimal(0)
        if pivot != j:
            a[j], a[pivot] = a[pivot], a[j]
            result = -result
        entry = a[j][j]
        result *= entry
        for i in range(j+1,len(a)):
            ratio = a[i][j]/entry
            for k in range(j+1,len(a)):
                a[i][k] -= ratio*a[j][k]
    return result

def candidate_root(c):
    """Decimal arithmetic only proposes a root; exact CW inequalities certify it."""
    p, text, w = len(c['w']), c['v'], c['w']
    support = [r for r,a in enumerate(w) if a == text[-1]]
    with localcontext() as ctx:
        ctx.prec = 175
        def det(t):
            den = 1/(1-t)
            cols = []
            for j in support:
                z = [Decimal(int(r==j)) for r in range(p)]
                for a in text:
                    pref, suff = Decimal(0), sum(z)
                    new = []
                    for r in range(p):
                        new.append(den*(pref+t*suff) if w[r]==a else Decimal(0))
                        pref += z[r]
                        suff -= z[r]
                    z = new
                cols.append(z)
            return determinant([[Decimal(int(i==j))-cols[j][r]
                                 for j in range(len(support))] for i,r in enumerate(support)])
        num, den = c['x'].as_integer_ratio()
        t = (Decimal(num)/den)**p
        a, b = t*(1-Decimal('1e-9')), t*(1+Decimal('1e-9'))
        fa, fb = det(a), det(b)
        for _ in range(20):
            if abs(fb) < Decimal('1e-160'):
                break
            a, b, fa = b, b-fb*(b-a)/(fb-fa), fb
            fb = det(b)
        assert abs(fb) < Decimal('1e-155'), 'candidate root did not converge'
        seed = int(b*(Decimal(2)**500))
        xseed = int((b**(Decimal(1)/p))*(Decimal(2)**v.BITS))
        return str(seed), xseed

def check(c, witness):
    seed, xseed = candidate_root(c)
    m, y, _ = v.perron(c['w'], c['v'], seed, need_left=False,
                       trial_steps=2700, column_steps=1000, width_digits=50)
    xradius = 1 << (v.BITS-440)
    x = v.Ball(xseed-xradius,xseed+xradius)
    assert x.lo**m.p <= m.t.lo*(v.SCALE**(m.p-1))
    assert x.hi**m.p >= m.t.hi*(v.SCALE**(m.p-1))
    diag, z = [], v.ONE
    for _ in range(m.p):
        z = z*x
        diag.append(z)
    inverse = [z.reciprocal() for z in diag]
    def act(a, z):
        return [d*b for d,b in zip(diag, m.letter(a,[q*b for q,b in zip(inverse,z)]))]
    y = [d*b for d,b in zip(diag,y)]
    maximum = v.Ball(max(z.lo for z in y), max(z.hi for z in y))
    y = v.times(maximum.reciprocal(),y)
    phases = []
    z = y
    for a in c['v']:
        phases.append(z)
        z = act(a,z)
    maxphase = v.Ball(max(z.lo for row in phases for z in row))
    extras = [[v.rational(a,10**12)*maxphase for a in row] for row in c['extra']]
    vertices = phases+extras
    assert all(v.primitive(c['v']) for _ in [0])
    assert all(len(row)==m.p and all(a.lo>=0 for a in row) for row in vertices)
    assert any(all(a.lo>0 for a in row) for row in extras)
    required = {(i,a) for i in range(len(vertices)) for a in '01'}-{(i,a) for i,a in enumerate(c['v'])}
    theta = 0
    for i,a,coeff in witness['comb']:
        edge = i,str(a)
        assert edge in required
        required.remove(edge)
        assert len(coeff)==len(vertices) and all(type(b) is int and b>=0 for b in coeff)
        assert sum(coeff)<10**15
        theta = max(theta,sum(coeff))
        image = act(str(a),vertices[i])
        for r in range(m.p):
            rhs = v.total([v.rational(b,10**15)*row[r] for b,row in zip(coeff,vertices)])
            assert image[r].hi <= rhs.lo, ('witness domination', c['w'],i,a,r)
    assert not required and theta==witness['theta']
    return {'w':c['w'], 'v':c['v'], 'theta_numerator':theta, 'edges':len(witness['comb'])}

def main():
    s = json.loads((v.BASE/'onecycle/s16.json').read_text())
    e = json.loads((v.BASE/'onecycle/e16.json').read_text())
    byword = {c['w']:c for c in s['ok']}
    words = sorted(e)
    # Fixed strata, both endpoints, weakest margins, and the longest cycles.
    selected = set(words[::23]) | {words[0],words[-1]}
    selected.update(sorted(words,key=lambda w:e[w]['theta'],reverse=True)[:12])
    selected.update(sorted(words,key=lambda w:(len(byword[w]['v']),w),reverse=True)[:6])
    rows, start = [], time.monotonic()
    for index,w in enumerate(sorted(selected)):
        row = check(byword[w],e[w])
        rows.append(row)
        print('SAMPLE',index+1,len(selected),json.dumps(row),'elapsed',round(time.monotonic()-start,2),flush=True)
    Path('independent_sample.json').write_text(json.dumps(rows,indent=2))
    print('SAMPLE_TOTAL',len(rows),'EDGES',sum(r['edges'] for r in rows),
          'MAX_THETA',max(r['theta_numerator'] for r in rows),flush=True)

if __name__=='__main__':
    main()
