"""All finite base pairs, all prescriptions and two negative controls."""
from itertools import combinations

def subsets(items, k):
    return (frozenset(t) for t in combinations(items, k))

def axiom(f):
    for p, a in f.items():
        for q, b in f.items():
            for i in p-q:
                if not any(f.get(p-{i}|{j},float('-inf')) +
                           f.get(q-{j}|{i},float('-inf')) >= a+b for j in q-p):
                    return False
    return True

def value(t, kind, d):
    counts = [len(t & {2*i,2*i+1}) for i in range(d)]
    if kind == 'P':
        return -sum(i+1 for i,n in enumerate(counts) if n == 2)
    if kind == 'Q':
        return -(counts[0]+counts[1]-2)**2
    if any(n != 1 for n in counts[4:]):
        return None
    paired = [i for i,n in enumerate(counts[:4]) if n == 2]
    if len(paired) < 2 or paired == [2,3]:
        return 0
    return None

def check(d, kind):
    E = frozenset(range(2*d))
    A = frozenset(range(0,2*d,2))
    B = E-A
    f = {t:v for t in subsets(E,d) if (v:=value(t,kind,d)) is not None}
    assert axiom(f)
    g = {A^c:v+f[E-c] for c,v in f.items() if E-c in f}
    initial = g[E]
    good = sorted((z for z in g if g[z]>=initial),key=len)
    independent = set()
    coindependent = set()
    for b in f:
        for j in range(d+1):
            independent.update(subsets(b,j))
            coindependent.update(subsets(E-b,j))
    weights = {i:1+(7*i+3)%11 for i in E}
    def cost(z):
        return sum(weights[i] for i in z)
    violations = minima = 0
    for size in range(2*d+1):
        for H in subsets(E,size):
            X,Y = H&A,H&B
            h = max(len(b&H) for b in f)
            star = max(len(H-b) for b in f)
            m = min(h,star)
            minimal = []
            for z in good:
                if H <= z and all(not prev < z for prev in minimal):
                    minimal.append(z)
                    assert z-H in independent and z-H in coindependent
            minima += len(minimal)
            k = len(minimal[0])//2
            assert k <= size
            if m <= max(len(X),len(Y))+1:
                assert k <= m
            violations += bool(X and Y and k >= size)
            opt = max(g[z]-cost(z-H) for z in g if H <= z)
            budget = 0
            for i in range(m-len(X)+1):
                for J in subsets(A-X,i):
                    for l in range(m-len(Y)+1):
                        for K in subsets(B-Y,l):
                            if (J|K in independent and J|K in coindependent
                                and X|J in independent and X|J in coindependent
                                and Y|K in independent and Y|K in coindependent):
                                budget = max(budget,cost(J|K))
            assert opt >= initial-budget
    assert not axiom({A:0,B:0})
    print(d,kind,len(f),len(good),minima,violations)
    return minima,violations

if __name__ == '__main__':
    print('d family bases good minimal tightened-failures')
    for rank in (4,5,6):
        for family in 'PQV':
            n,v = check(rank,family)
            if family == 'P':
                assert v > 0
    print('Axiom rejection and tightened-bound controls passed in each rank.')
