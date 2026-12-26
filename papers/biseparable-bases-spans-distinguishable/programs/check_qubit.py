"""Three qubits: a locally distinguishable basis of span(U) and of its complement."""
from itertools import product
from vectors import *

def t(a, b, c):
    return [x * y * z for x, y, z in product(a, b, c)]

p, m, o, l, u, v = (1, 1), (1, -1), (1, 0), (0, 1), (2, 1), (1, -2)
e = [t(p, m, l), t(m, p, u), t(p, p, m), t(m, m, l), t(p, m, o), t(p, p, p), t(m, p, v), t(m, m, o)]

def comb(*terms):
    return [sum(c * e[i][j] for c, i in terms) for j in range(8)]

U = qubit_ubb()
assert all(dot(a, b) == 0 for i, a in enumerate(U) for b in U[:i]) and len(U) == 6
W = nullspace(U, 8)
assert len(W) == 2
S = [comb((5, 0), (-1, 1)), comb((1, 2), (-1, 3)), e[4], e[5], e[6], e[7]]
Sc = [comb((1, 0), (1, 1)), comb((1, 2), (2, 3))]

def is_tree_measurement(basis):
    """A and B measure in +/-; C's basis depends on their outcomes: 8 orthogonal projectors."""
    return all(dot(basis[i], basis[j]) == 0 for i in range(8) for j in range(i)) and all(dot(x, x) for x in basis)

def outcomes(state):
    return {i for i in range(8) if dot(e[i], state)}

assert is_tree_measurement(e)
for i, (first, second, charlie) in {0: (p, m, l), 4: (p, m, o), 1: (m, p, u), 6: (m, p, v),
                                    2: (p, p, m), 5: (p, p, p), 3: (m, m, l), 7: (m, m, o)}.items():
    assert e[i] == t(first, second, charlie)
assert all(dot(a, b) == 0 for i, a in enumerate(S) for b in S[:i])
assert all(dot(s, w) == 0 for s in S for w in U and W)
assert all(dot(a, b) == 0 for i, a in enumerate(Sc) for b in Sc[:i])
assert all(dot(w, x) == 0 for w in Sc for x in U) and len(S) == 6
for name, basis in (("span(U)", S), ("complement", Sc)):
    sets = [outcomes(s) for s in basis]
    assert all(not (a & b) for i, a in enumerate(sets) for b in sets[:i])
    print(name, "norms", [dot(s, s) for s in basis], "outcome sets", [sorted(x) for x in sets])
# controls
bad = comb((5, 0), (-2, 1))
assert any(dot(bad, w) for w in W)
print("control: 5e0-2e1 is not orthogonal to the complement:", [str(dot(bad, w)) for w in W])
assert outcomes(S[0]) & outcomes(e[1])
print("norms of e_i", [dot(x, x) for x in e])
print("ALL QUBIT CHECKS PASSED")
