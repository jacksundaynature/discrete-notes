"""Suggest witnesses by interior collocation. No accuracy assumptions in the verifier."""
from gmpy2 import mpz
from functools import lru_cache
import json

scale = mpz(10)**46
def indices(d):
    return [(i,j) for i in range(d+1) for j in range(d+1-i)]

def solve(rows):
    n = len(rows)
    for i in range(n):
        pivot = max(range(i,n), key=lambda k: abs(rows[k][i]))
        rows[i],rows[pivot] = rows[pivot],rows[i]
        row = rows[i]
        tail = [z*scale//row[i] for z in row[i+1:]]
        row[i+1:] = tail
        for other in rows[i+1:]:
            factor = other[i]
            other[i+1:] = [z-factor*w//scale for z,w in zip(other[i+1:],tail)]
    sol = [0]*n
    for i in reversed(range(n)):
        sol[i] = rows[i][-1]-sum(a*b for a,b in zip(rows[i][i+1:n],sol[i+1:]))//scale
    return sol

@lru_cache(None)
def build(m,n):
    d = 3*n
    rows = []
    for a,b in indices(n-1):
        x,y = 3*a+1,3*b+1
        val = {(i,j):mpz(x**i*y**j*d**(n-i-j)) for i,j in indices(n)}
        # Product rule on X^i Y^j (2 + l W).
        row = []
        for i,j in indices(n-1):
            l = m+2*(i+j)
            c = 2*d+l*(d-x-y)
            p = val[i,j]*c
            lap = 0
            if i: lap += 4*i*(m+i)*val[i-1,j]
            if j: lap += 2*j*(2*j-1)*val[i,j-1]
            k = -lap*c+(4*m+6+8*(i+j))*l*val[i,j]*d
            row.append((p*d,p*x,k*d))
        rows.append(list(zip(*row)))
    return rows

def propose(m,k,n):
    rows = build(m,n)
    t = k*k*scale//40000
    energy = ((2*m+1)*k*scale//200 if k>=200*m else m*(m+4)*scale+4*t//5)+scale//12
    coeff = [scale]+[0]*(len(rows)-1)
    for _ in range(6):
        mat = []
        for values,xvalues,kinetic in rows:
            eq = [a*scale+t*b-energy*c for a,b,c in zip(kinetic,xvalues,values)]
            eq[0] = -sum(a*b for a,b in zip(values,coeff))
            mat.append(eq+[-(kinetic[0]*scale+t*xvalues[0]-energy*values[0])])
        update = solve(mat)
        coeff[1:] = update[1:]
        energy += update[0]
    return [int((c+10**27//2)//10**27) for c in coeff]

brackets = [(545,546),(854,855),(1139,1141),(1411,1413),(1674,1676)]
for m in range(10):
    fields = set(range(0,1751,50))
    for i,ab in enumerate(brackets):
        if m in (i,i+1): fields.update(ab)
    for k in sorted(fields):
        n = 12 if k<=1450 else 14
        print(json.dumps([m,k,n,propose(m,k,n)],separators=(',',':')),flush=True)
