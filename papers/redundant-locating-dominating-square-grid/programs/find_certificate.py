"""Optional discovery LP. Python with NumPy and SciPy. Print the six integers."""
import os
for variable in ("OPENBLAS_NUM_THREADS","OMP_NUM_THREADS","MKL_NUM_THREADS","VECLIB_MAXIMUM_THREADS"):
    os.environ[variable] = "1"

from itertools import combinations
import numpy as np
from scipy.optimize import linprog

from sys import argv
blocks = [{0, 1, 1j, 1+1j}]
if argv[1:] == ["16"]:
    blocks.append({1, 2, 1+1j, 2+1j})
centres = set.union(*blocks)
cross = {u: {u,u+1,u-1,u+1j,u-1j} for u in centres}
window = sorted(set.union(*cross.values()),key=lambda u:(u.real,u.imag))
patterns = np.arange(2**len(window))

def hits(points):
    return sum((patterns >> window.index(u)) & 1 for u in points)

for u in centres:
    patterns = patterns[hits(cross[u])>=2]
for u,v in combinations(centres,2):
    distinguishing = (cross[u]^cross[v]) | {u,v}
    patterns = patterns[hits(distinguishing)>=2]

# Generate the columns as monomial differences on a side, summed over D4.
matrix = np.zeros((len(patterns),5),dtype=int)
rhs = 0
for block in blocks:
    rhs += 14-8*hits(block)
    centre_sum = sum(block)/2
    for a in block:
        for b in block:
            if abs(a-b)!=1:
                continue
            inward = centre_sum-a-b
            d = a+inward
            c = b+inward
            x,y = a-inward,b-inward
            q,z = a-(b-a),d+inward
            def mon(*points):
                return hits(points)==len(points)
            for j,(s,t) in enumerate([((x,),(a,)),((x,a),(a,d)),((x,b),(a,c)),
                                      ((x,b,c),(q,d,z)),((x,y),(a,b))]):
                matrix[:,j] += mon(*s).astype(int)-mon(*t).astype(int)
# Use both signs of every column, with nonnegative magnitudes.
lp = linprog(np.ones(10),A_ub=np.column_stack((-matrix,matrix)),b_ub=-rhs,
             method="highs",options={"threads":1})
if not lp.success:
    raise RuntimeError(lp.message)
raw = lp.x[:5]-lp.x[5:]
print("window",len(window),"rows",len(patterns),"LP",raw)
candidate = np.rint(raw).astype(int)
if not np.all(matrix @ candidate >= rhs):
    raise ArithmeticError("rounding failed")
print("six coefficients",*candidate,-candidate[3])
