"""Finite definition checks, exhaustive orbit census, and rejecting controls."""
from fractions import Fraction as F
from pathlib import Path
import copy
import itertools
import json
import random
import independent as v

def arithmetic():
    rng = random.Random(475)
    for _ in range(300):
        a,b = sorted(rng.sample(range(-100,101),2))
        c,d = sorted(rng.sample(range(-100,101),2))
        x,y = v.rational(a,7),v.rational(b,7)
        z,t = v.rational(c,11),v.rational(d,11)
        left,right = v.Ball(x.lo,y.hi),v.Ball(z.lo,t.hi)
        product = left*right
        for p,q in itertools.product((F(a,7),F(b,7)),(F(c,11),F(d,11))):
            assert F(product.lo,v.SCALE) <= p*q <= F(product.hi,v.SCALE)
        positive = v.Ball(v.rational(1,17).lo,v.rational(5,17).hi).reciprocal()
        assert F(positive.lo,v.SCALE) <= F(17,5) and F(positive.hi,v.SCALE) >= 17
    print('ARITHMETIC 300 interval endpoint controls PASS',flush=True)

def occ(pattern, text):
    dp = [1]+[0]*len(pattern)
    for a in text:
        for j in range(len(pattern),0,-1):
            if pattern[j-1]==a:
                dp[j] += dp[j-1]
    return dp[-1]

def transfer_series(w,k,pattern,N):
    p = len(w)
    z = [[int(r==(k-1)%p)]+[0]*(N-1) for r in range(p)]
    for a in pattern:
        prefix = [[0]*N]
        for row in z:
            prefix.append([b+c for b,c in zip(prefix[-1],row)])
        out = []
        for r in range(p):
            if w[r]!=a:
                out.append([0]*N)
                continue
            before = prefix[r]
            after = [b-c for b,c in zip(prefix[-1],before)]
            row, accumulated = [], 0
            for n in range(N):
                accumulated += before[n]+(after[n-1] if n else 0)
                row.append(accumulated)
            out.append(row)
        z = out
    terminal = [0]*N
    for r,row in enumerate(z):
        offset = int(k>0 and r>=k)
        for n in range(offset,N):
            terminal[n] += row[n-offset]
    for n in range(1,N):
        terminal[n] += terminal[n-1]
    return terminal

def finite_checks():
    classes = json.loads((v.BASE/'twocycle/cert16b.json').read_text())
    patterns = [''.join(s) for n in range(6) for s in itertools.product('01',repeat=n)]
    count = 0
    for c in classes:
        w = c['w']
        for k in range(16):
            shifted = w[k:]+w[:k]
            for u in patterns:
                values = transfer_series(w,k,u,5)
                expected = [occ(u,shifted*m) for m in range(5)]
                assert values==expected,(w,k,u,values,expected)
                count += 5
    print('DIRECT_DP',count,'cases: seven classes, 16 shifts, m=0..4, patterns length=0..5 PASS',flush=True)

def census():
    words = [format(n,'016b') for n in range(1<<15)]
    primitive_classes = {v.canonical(w) for w in words if v.primitive(w)}
    s = json.loads((v.BASE/'onecycle/s16.json').read_text())
    e = json.loads((v.BASE/'onecycle/e16.json').read_text())
    one = {v.canonical(w) for w in e}
    byword = {c['w']:c for c in s['ok']}
    assert len(byword)==len(s['ok'])==len(e)==len(one)==1137
    assert set(e)==set(byword)
    for w in e:
        assert v.primitive(w) and e[w]['v']==byword[w]['v']
    two = {c['w'] for c in json.loads((v.BASE/'twocycle/cert16b.json').read_text())}
    assert len(primitive_classes)==1144 and primitive_classes-one==two
    rows = json.loads(Path('independent_all.json').read_text())
    failing = {row['w'] for row in rows if row['case']=='fails'}
    closure = {g(w) for w in failing for g in (lambda u:u,)+v.SYMMETRIES}
    cyclic = {min(w[k:]+w[:k] for k in range(16)) for w in closure}
    rc = {min(w,w[::-1],v.complement(w),v.complement(w)[::-1]) for w in closure}
    assert len(failing)==16 and len(closure)==32 and len(cyclic)==8 and len(rc)==11
    Path('census.json').write_text(json.dumps({'primitive_classes':1144,'one_cycle':1137,
        'two_cycle_classes':sorted(two),'failing_words':sorted(closure),
        'failure_RC_representatives':sorted(rc)},indent=2))
    print('CENSUS primitive=1144 one_cycle=1137 two_cycle=7; failure closure=32, cyclic classes=8, reversal/complement classes=11 PASS',flush=True)

def controls():
    c = json.loads((v.BASE/'twocycle/cert16.json').read_text())['classes'][0]
    m,ys,ls = v.spectral_data(c)
    d,s = c['dirs'][0],c['dirs'][0]['shifts'][0]
    i,j = c['vs'].index(d['i']),c['vs'].index(d['j'])
    def poly(cert):
        return v.check_polytope(m,[(d['j'][::-1],ls[j]),
            (d['i'][::-1],v.times(v.rational(d['g'],10**12),ls[i]))],cert['extra'],cert['comb'],True)
    passed = 0
    def rejected(name,fn):
        nonlocal passed
        try:
            fn()
        except AssertionError as error:
            passed += 1
            print('REJECTED',name,str(error)[:100],flush=True)
            return
        raise AssertionError('damaged control accepted: '+name)
    poly(d['start'])
    bad = copy.deepcopy(d['start'])
    bad['comb'][0][2] = [[a,0] for a,b in bad['comb'][0][2]]
    rejected('zero domination combination',lambda:poly(bad))
    missing = copy.deepcopy(d['start']);missing['comb'].pop()
    rejected('missing edge',lambda:poly(missing))
    duplicate = copy.deepcopy(d['start']);duplicate['comb'].append(duplicate['comb'][0])
    rejected('duplicate edge',lambda:poly(duplicate))
    negative = copy.deepcopy(d['start']);negative['comb'][0][2][0][1] = -1
    rejected('negative coefficient',lambda:poly(negative))
    rejected('shifted root',lambda:v.perron(c['w'],c['vs'][0],str(int(c['T'])+(1<<40))))
    vertices,_ = poly(d['start'])
    rejected('wrong start endpoint',lambda:v.check_exits(m,m.unit(0),s['ua'],d['i'],d['c'],d['j'],ys[i],ys[j],ls[i],ls[j],vertices))
    badm = copy.deepcopy(c['modes'][d['i']]);badm[0][0]=[(1<<420)*int(r==2) for r in range(m.p)]
    f = m.row_image(d['c'],ls[j])
    rejected('damaged mode direction',lambda:v.deficit_proof(m,m.unit((s['k']-1)%16),s['ua'],d['i'],ys[i],ls[i],f,badm))
    print('INDEPENDENT_DAMAGED_CONTROLS',passed,'rejected; unmodified certificate accepted',flush=True)

if __name__=='__main__':
    arithmetic()
    finite_checks()
    census()
    controls()
