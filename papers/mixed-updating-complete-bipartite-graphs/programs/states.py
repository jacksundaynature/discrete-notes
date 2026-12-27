"""Direct differentiation of the absorbing chain on configurations or part counts."""
from fractions import Fraction as Q
from itertools import product
from math import lcm
from pairs import bipartite, slopes


def eliminate(rows):
    # Clear row denominators, then eliminate over integers using exact divisions.
    for i, row in enumerate(rows):
        den = lcm(*(x.denominator for x in row))
        rows[i] = [int(x*den) for x in row]
    last = 1
    n = len(rows)
    for k in range(n):
        pivot = rows[k][k]
        assert pivot
        for i in range(k+1,n):
            row = rows[i]
            mult = row[k]
            for j in range(k+1,len(row)):
                row[j], rem = divmod(pivot*row[j] - mult*rows[k][j], last)
                assert not rem
            row[k] = 0
        last = pivot
    result = []
    for t in range(n,len(rows[0])):
        col = [Q(0)] * n
        for i in reversed(range(n)):
            col[i] = (Q(rows[i][t]) - sum(rows[i][j]*col[j] for j in range(i+1,n))) / rows[i][i]
        result.append(col)
    return result


def direct(graph, parts, delta, benefit, cost):
    # Use exchangeability only within the supplied vertex blocks.
    size = len(graph)
    verts = range(size)
    which = [next(k for k, block in enumerate(parts) if i in block) for i in verts]
    states = list(product(*(range(len(block)+1) for block in parts)))
    transient = states[1:-1]
    idx = {s: i for i,s in enumerate(transient)}
    n = len(idx)
    system = []
    for state in transient:
        coop = {i for block, count in zip(parts, state) for i in block[:count]}
        fitness_change = [sum(benefit*(j in coop) - cost*(i in coop) for j in graph[i])-1 for i in verts]
        row = [Q(0)]*(2*n+2)
        for target in verts:
            for parent in graph[target]:
                if (target in coop) == (parent in coop):
                    continue
                nxt = list(state)
                nxt[which[target]] += 1 if parent in coop else -1
                # Differentiate the two probability quotients separately.
                for pool, prefactor in [(graph[target], delta/Q(size)), (verts, (1-delta)/Q(len(graph[parent])))]:
                    den = len(pool)
                    slope = prefactor*(fitness_change[parent]*den-sum(fitness_change[j] for j in pool))/(den*den)
                    for offset, value in [(0, prefactor/den), (n, slope)]:
                        row[offset+idx[state]] += value
                        if tuple(nxt) in idx:
                            row[offset+idx[tuple(nxt)]] -= value
                        elif tuple(nxt) == states[-1]:
                            row[-2 if offset == 0 else -1] += value
        system.append(row)
    neutral, = eliminate([r[:n]+[r[-2]] for r in system])
    source = [row[-1]-sum(x*y for x,y in zip(row[n:2*n],neutral)) for row in system]
    deriv, = eliminate([row[:n]+[z] for row,z in zip(system,source)])
    single = []
    for k in which:
        start = tuple(int(j == k) for j in range(len(parts)))
        back = tuple(len(part)-s for part,s in zip(parts,start))
        single.append((neutral[idx[start]],deriv[idx[start]],-deriv[idx[back]]))
    return list(zip(*single)), dict(zip(transient,deriv)), system, source


def check_small():
    cases = {
        "K2": bipartite(1,1),
        "star4": bipartite(1,3),
        "K2,3": bipartite(2,3),
        "triangle": [[1,2],[0,2],[0,1]],
        "path4": [[1],[0,2],[1,3],[2]],
        "paw": [[1,2,3],[0,2],[0,1],[0]],
        "cycle6": [[(i-1)%6,(i+1)%6] for i in range(6)],
    }
    count = 0
    for name,g in cases.items():
        blocks = [[i] for i in range(len(g))]
        for d in [Q(0),Q(2,5),Q(1)]:
            for b,c in [(1,0),(0,1),(7,2)]:
                (p,y,z), *_ = direct(g,blocks,d,b,c)
                v,s = slopes(g,d,b,c)
                assert tuple(v) == p and tuple(s) == y and sum(y+z) == 0
                count += 1
                if d == 1 and c == 0:
                    print(name,"dB benefit",*y)
                    assert all(val == 0 for val in y) == (name in ("K2","star4","K2,3"))
                    if name == "triangle":
                        assert set(y) == {Q(-1,6)}
                    if name == "path4":
                        assert y == (Q(1,18),Q(11,126),Q(11,126),Q(1,18))
                if name == "star4" and d == 1 and b == 0:
                    assert y == (Q(-1,8),)*4
    print(count, "full-state comparisons passed")


def check_counts():
    from moments import coefficients
    for m,n in [(1,1),(1,5),(2,2),(2,3),(2,16),(3,5),(4,4)]:
        g = bipartite(m,n)
        parts = [list(range(m)),list(range(m,m+n))]
        for d in [Q(0),Q(1,3),Q(9,10),Q(1)]:
            b = 1000 if (m,n) == (2,16) else 23
            (p,y,z), table, matrix, source = direct(g,parts,d,b,1)
            gain, loss = coefficients(m,n,d)
            assert sum(p) == 1 and sum(y+z) == 0 and sum(y)/(m+n) == b*gain-loss
            if (m,n) == (2,16) and d != Q(1,3):
                print("K(2,16)", d, "C", y[0], y[-1], "D", z[0], z[-1], "mean", sum(y)/18)
                assert all((a>0) == (d==Q(9,10)) for a in y)
                # Recover the quadratic from four entries and test every state.
                table[0,0] = table[m,n] = Q(0)
                C = (table[1,0]+table[0,1]-table[1,1])/2
                A = table[1,0]-table[2,0]/2
                B = table[0,1]-table[0,2]/2
                H = table[2,0]-32*C
                print("quadratic",A,B,C,H)
                def value(i,j):
                    return A*i*(2-i)+B*j*(16-j)+C*(16*i+2*j-2*i*j)+H*(Q(i,2)-Q(j,16))
                assert all(value(i,j)==s for (i,j),s in table.items())
                def residual(errors):
                    trial = [value(i,j)+errors*i*(2-i) for i,j in table if 0 < i+j < m+n]
                    return sum(sum(a*x for a,x in zip(row,trial)) != target
                               for row,target in zip(matrix,source))
                assert residual(0) == 0 and residual(1) > 0
                print("residual failures after adding 1 to A",residual(1))
    print("28 count-chain comparisons passed")


if __name__ == "__main__":
    check_small()
    check_counts()
