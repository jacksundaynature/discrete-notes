"""Independent checks from the displayed state definitions and ordinary mex."""
import json
from collections import Counter
from pathlib import Path

ROOT = Path(__file__).resolve().parent

def typ(m, p, y):
    z = (y-p) % (2*m+1)
    return 2 if z == 0 else (z-1) % 2

def state_rows(m, kind, i=0, u=0):
    K = 2*m+1
    if kind == 'Z':
        return [], 0
    if kind == 'O':
        return [[2]+[3,2]*i+[0,1]*(m-i)], 2*i
    if not u:
        if i == 1:
            return [[2]+[3,2]*(m-1)+[3,0], [1,3]+[0,1]*(m-1)+[0]], 1
        return [[2]+[0,1]*(i-1)+[2,3]*(m-i)+[2,0]], 2*i-1
    rows = [[2]+[0,1]*(m-1)+[2,0]]
    rows += [[typ(m, 2*(m-r)+1, x) for x in range(K)] for r in range(2,u+1)]
    rows += [[1,0]*(i-1)+[1]+[2,3]*(m-u-i)+[2]+[0,1]*u+[0]]
    return rows, 2*i-1

def state_word(m, X, start, end):
    rows, p = state_rows(m, *X)
    K = 2*m+1
    assert all(len(row)==K for row in rows)
    def at(y):
        r,x = divmod(y,K)
        if r <= 0:
            return typ(m,0,y)
        if r <= len(rows):
            return rows[r-1][x]
        return typ(m,p,y)
    return [at(y) for y in range(start,end)]

def mex(vals):
    s = set(vals)
    return next(v for v in range(4) if v not in s)

def local_tests():
    counts = Counter()
    ms = list(range(2,25))+[32,48,64]
    for m in ms:
        k,K = 2*m,2*m+1
        end = (m+6)*K
        states = [('Z',0,0)]+[('O',i,0) for i in range(1,m)]
        states += [('S',i,u) for i in range(1,m+1) for u in range(m-i+1)]
        for X in states:
            inp = state_word(m,X,0,end)
            for eps in (1,-1):
                actual = [typ(m,eps,y) for y in range(-k,0)]
                for y in range(end):
                    actual.append(mex((actual[-1],actual[-k],inp[y])))
                kind,i,u = X
                if kind == 'Z' or (kind=='O' and i==1 and eps==1) or (kind=='S' and i==m and eps==-1):
                    expected = [typ(m,eps,y) for y in range(-k,end)]
                else:
                    if kind=='O':
                        Y = ('O',i-1,0) if eps==1 else X
                        delta = K+1 if eps==1 else k
                    else:
                        Y = ('S',i,min(u+1,m-i)) if eps==1 else ('S',i+1,min(u,m-i-1))
                        delta = 1 if eps==1 else k
                    expected = state_word(m,Y,-k-delta,end-delta)
                assert actual == expected, ('transition',m,X,eps)
                counts['transitions'] += 1
                counts['letters'] += len(actual)
        for P in range(K):
            actual = [typ(m,P,y) for y in range(-k,0)]
            for y in range(end):
                actual.append(mex((actual[-1],actual[-k],typ(m,k,y))))
            if P in (0,k-1):
                expected = [typ(m,P,y) for y in range(-k,end)]
            elif P % 2:
                X = ('O',m-1-(P-1)//2,0)
                shift = P-K
                expected = state_word(m,X,-k-shift,end-shift)
            else:
                X = ('S',m+1-P//2,0)
                shift = P-2*K
                expected = state_word(m,X,-k-shift,end-shift)
            assert actual == expected, ('start',m,P)
            counts['starts'] += 1
            counts['letters'] += len(actual)
    out = {'m_values':ms, **counts, 'failures':0}
    print(json.dumps(out),flush=True)
    return out

if __name__ == '__main__':
    out = local_tests()
    (ROOT/'local_results.json').write_text(json.dumps(out,indent=2)+'\n')
