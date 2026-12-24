"""Exact fixed-point PF enclosures and final certificate decisions.

Only LP witness search uses floating point. Birkhoff contraction is bounded
with a rational residual and an integer square-root bound. Every acceptance
condition uses integers or fractions.
"""
import os
for variable in ('OPENBLAS_NUM_THREADS','OMP_NUM_THREADS','MKL_NUM_THREADS','NUMEXPR_NUM_THREADS'):
    os.environ[variable] = '1'
import copy
import hashlib
import itertools
import json
import math
import sys
import time
import warnings
from collections import Counter
from fractions import Fraction as F
from pathlib import Path
warnings.filterwarnings('ignore', message='Unrecognized options detected')

BASE = Path(__file__).resolve().parent
S = 10**30
Q = 10**15

def ceil_div(a, b):
    return -(-a // b)

def primitive(text):
    return bool(text) and all(text != text[:d]*(len(text)//d)
        for d in range(1,len(text)) if len(text)%d == 0)

def matrices(word, center, upper):
    p = len(word)
    divide = ceil_div if upper else lambda a,b:a//b
    powers = [S]
    for _ in range(p):
        powers.append(divide(powers[-1]*center,S))
    common = S-powers[-1]
    assert 0 < center < S and common > 0
    weights = [None]+[divide(t*S,common) for t in powers[1:]]
    return [[[weights[1+(r-s-1)%p] if int(word[r])==a else 0
              for s in range(p)] for r in range(p)] for a in (0,1)]

def mv(matrix, vector, upper):
    divide = ceil_div if upper else lambda a,b:a//b
    return [divide(sum(a*b for a,b in zip(row,vector)),S) for row in matrix]

def check(c, collect=False, witness=None):
    word, cycle = c['w'], c['v']
    p = len(word)
    assert set(word) == {'0','1'} and set(cycle) <= {'0','1'} and primitive(cycle)
    assert all(len(z)==p and all(type(t) is int and t>=0 for t in z) for z in c['extra'])
    # The float is just an initial bracket proposal, converted exactly.
    fn, fd = c['x'].as_integer_ratio()
    center = fn*S//fd
    cache = {}
    def apply(vector, x, upper):
        key = (x,upper)
        if key not in cache:
            cache[key] = matrices(word,x,upper)
        for a in cycle:
            vector = mv(cache[key][int(a)],vector,upper)
        return vector
    y = [S]*p
    for _ in range(400):
        y = apply(y,center,False)
        maximum = max(y)
        assert maximum > 0
        y = [t*S//maximum for t in y]
    support = [i for i,t in enumerate(y) if t]
    assert support == [i for i,a in enumerate(word) if a==cycle[-1]]
    left, right = center-S//10**9, center+S//10**9
    for _ in range(45):
        middle = (left+right)//2
        if sum(apply(y,middle,True)) < sum(y):
            left = middle
        else:
            right = middle
    left -= S//10**13
    right += S//10**13
    low_image, high_image = apply(y,left,True), apply(y,right,False)
    assert all(low_image[i] <= y[i] <= high_image[i] for i in support), 'root bracket'
    # Strict monotonicity identifies the unique PF root x0 in this bracket.
    upper_image, lower_image = apply(y,right,True), apply(y,left,False)
    residual = max(F(upper_image[i],y[i]) for i in support) / min(F(lower_image[i],y[i]) for i in support)-1
    assert residual >= 0
    lower_columns, upper_columns = {}, {}
    for j in support:
        unit = [S*int(i==j) for i in range(p)]
        lower_columns[j] = apply(unit,left,False)
        upper_columns[j] = apply(unit,right,True)
    cross_num, cross_den = 1,1
    for i,ell,j,k in itertools.product(support,repeat=4):
        numerator = upper_columns[j][i]*upper_columns[k][ell]
        denominator = lower_columns[j][ell]*lower_columns[k][i]
        assert denominator > 0
        if numerator*cross_den > cross_num*denominator:
            cross_num, cross_den = numerator,denominator
    root_upper = math.isqrt(ceil_div(cross_num,cross_den))
    if root_upper*root_upper*cross_den < cross_num:
        root_upper += 1
    assert root_upper*root_upper*cross_den >= cross_num
    # d_H(y,y*) <= residual*(root_upper+1)/2 = E.
    # With one coordinate anchored, exp(+-E) bounds all coordinate ratios.
    error = residual*F(root_upper+1,2)
    assert 0 <= error < 1
    relative = error/(1-error)   # exp(E)-1 <= E/(1-E)
    assert relative <= F(1,10**8), 'PF error bound'
    delta = ceil_div(relative.numerator*S,relative.denominator)
    lower_ray = [max(0,t*(S-delta)//S) for t in y]
    upper_ray = [ceil_div(t*(S+delta),S) for t in y]
    lower_matrices, upper_matrices = matrices(word,left,False),matrices(word,right,True)
    lower_phases, upper_phases = [lower_ray],[upper_ray]
    for a in cycle[:-1]:
        lower_phases.append(mv(lower_matrices[int(a)],lower_phases[-1],False))
        upper_phases.append(mv(upper_matrices[int(a)],upper_phases[-1],True))
    # Distinct phase states avoid any ambiguity in the exact cycle graph.
    assert all(any(upper_phases[i][s]<lower_phases[j][s] or upper_phases[j][s]<lower_phases[i][s]
                   for s in range(p)) for i in range(len(cycle)) for j in range(i)), 'phase collision'
    maximum = max(max(z) for z in lower_phases)
    extras = [[t*maximum//10**12 for t in z] for z in c['extra']]
    assert any(all(t>0 for t in z) for z in extras), 'positive vertex'
    assert all(any(upper_phases[i][s]<z[s] or z[s]<lower_phases[i][s] for s in range(p))
               for i in range(len(cycle)) for z in extras), 'extra/phase collision'
    lower, upper = lower_phases+extras,upper_phases+extras
    # LP results are candidate rational witnesses only.
    if witness is None:
        import numpy as np
        from scipy.optimize import linprog
        array = np.array([[t/maximum for t in z] for z in lower]).T
    else:
        supplied = {(i,a):weights for i,a,weights in witness}
        assert len(supplied)==len(witness), 'duplicate witness edge'
    theta = 0
    combinations = []
    for i,z in enumerate(upper):
        for letter in (0,1):
            if i < len(cycle) and int(cycle[i]) == letter:
                continue
            target = mv(upper_matrices[letter],z,True)
            if witness is None:
                tf = np.array([t/maximum for t in target])
                candidate = linprog(np.ones(len(lower)),A_ub=-array,
                    b_ub=-(tf*(1+1e-9)+1e-10*(tf>0)),bounds=(0,None),method='highs',options={'threads':1})
                assert candidate.status == 0, ('LP',i,letter)
                image = array@candidate.x
                inflation = max([1.0]+[tf[s]/image[s] if image[s]>0 else 9.0 for s in range(p) if tf[s]>0])*(1+1e-10)
                weights = [int(max(0,t)*inflation*Q)+1 for t in candidate.x]
            else:
                weights = supplied.pop((i,letter))
            assert len(weights)==len(lower)
            assert all(type(t) is int and t>=0 for t in weights)
            assert sum(weights) < Q, ('coefficient sum',i,letter)
            assert all(sum(weight*z[s] for weight,z in zip(weights,lower)) >= Q*target[s] for s in range(p)), ('coordinate',i,letter)
            theta = max(theta,sum(weights))
            if collect:
                combinations.append([i,letter,weights])
    if witness is not None:
        assert not supplied, 'unexpected witness edge'
    return {'theta_num':theta,'theta_den':Q,'pf_error_num':relative.numerator,'pf_error_den':relative.denominator,
            'sqrt_bound':root_upper,'edges':len(cycle)+2*len(extras),
            **({'comb':combinations} if collect else {})}

def canonical(word):
    comp = word.translate(str.maketrans('01','10'))
    return min(u[i:]+u[:i] for u in (word,word[::-1],comp,comp[::-1]) for i in range(len(u)))

if __name__ == '__main__':
    start = time.monotonic()
    certificates = []
    for name in ('c2_12.json','c13.json'):
        path = BASE/name
        certificates.extend(json.loads(path.read_text()))
        print('INPUT',name,hashlib.sha256(path.read_bytes()).hexdigest(),flush=True)
    if len(sys.argv)>1:
        certificates = certificates[:int(sys.argv[1])]
    results = []
    for index,c in enumerate(certificates,1):
        result = check(c,collect=True)
        results.append({'w':c['w'],'v':c['v'],**result})
        if index%20 == 0 or index==len(certificates):
            print('PASS',index,'/',len(certificates),'last',c['w'],'elapsed_seconds',round(time.monotonic()-start,2),flush=True)
    Path('checked_455_witnesses.json').write_text(json.dumps(results,separators=(',',':')))
    print('BY_PERIOD',dict(sorted(Counter(len(c['w']) for c in certificates).items())),flush=True)
    print('THETA_MAX',max(F(r['theta_num'],r['theta_den']) for r in results),flush=True)
    print('PF_RELATIVE_MAX',max(F(r['pf_error_num'],r['pf_error_den']) for r in results),flush=True)
    if len(certificates)==455:
        all_classes = {canonical(''.join(word)) for p in range(2,14) for word in itertools.product('01',repeat=p) if primitive(''.join(word))}
        covered = {canonical(c['w']) for c in certificates}
        assert len(covered)==455 and len(all_classes)==457
        missing = sorted(all_classes-covered)
        assert missing==['000100111011','0001011']
        print('COVERAGE',len(all_classes),len(covered),'MISSING',missing,flush=True)
    print('ALL PASS',flush=True)
