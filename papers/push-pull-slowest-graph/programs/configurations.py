"""Section 6: the finite list of local configurations for maximum degree D, and the classes.

A configuration describes the step in which v (degree d, i informed neighbours) is informed:
  inner   states (o,e) of the i informed neighbours u of v: degree e, o neighbours outside S (v is one of them)
  outer   states (j,e) of the d-i other neighbours w of v: degree e, j neighbours in S
  edges   pairs (p,q), p<q, of adjacent neighbours of v; 0..i-1 are the informed ones, i..d-1 the others;
          edges between two informed neighbours change nothing and are not recorded
The further neighbours of the vertices u and w are not part of the list; check_certificate.py adds them one by one.
"""
from itertools import combinations_with_replacement as multisets


class Configuration:
    def __init__(self, i, d, inner, outer, edges):
        self.i, self.d, self.inner, self.outer, self.edges = i, d, inner, outer, edges
        # to_in[p], to_out[p]: number of recorded edges from neighbour p to informed / not informed neighbours of v
        self.to_in = [sum(1 for a, b in edges if b == p and a < i) for p in range(d)]
        self.to_out = [sum(1 for a, b in edges if (a == p and b >= i) or (b == p and a >= i)) for p in range(d)]
        # boundary edges with an end in {v} or N(v), each counted once
        self.b_loc = sum(o for o, e in inner) + sum(j - self.to_in[i + p] for p, (j, e) in enumerate(outer))

    def rest(self):
        """For every neighbour of v the further neighbours: (kind, state, number).
        kind 'uo': outside, next to u;  'wi': informed, next to w;  'wo': outside, next to w."""
        for p, (o, e) in enumerate(self.inner):
            yield 'uo', (o, e), o - 1 - self.to_out[p]
        for p, (j, e) in enumerate(self.outer, self.i):
            yield 'wi', (j, e), j - self.to_in[p]
            yield 'wo', (j, e), e - 1 - j - self.to_out[p]


def configurations(D):
    inner_states = [(o, e) for e in range(1, D + 1) for o in range(1, e + 1)]
    outer_states = [(j, e) for e in range(1, D + 1) for j in range(e)]
    for d in range(1, D + 1):
        for i in range(1, d + 1):
            pairs = [(p, q) for p in range(d) for q in range(p + 1, d) if q >= i]
            for mask in range(1 << len(pairs)):
                edges = [e for k, e in enumerate(pairs) if mask >> k & 1]
                for inner in multisets(inner_states, i):
                    if i > 1 and any(o == e for o, e in inner):
                        continue                    # an informed vertex without informed neighbour: S={v_1}, i=1
                    for outer in multisets(outer_states, d - i):
                        c = Configuration(i, d, inner, outer, edges)
                        if all(m >= 0 for _, _, m in c.rest()):
                            yield c


# Classes: ('t',o,e) all o boundary edges leave one vertex of degree e;  ('g',b) there are b boundary edges.
def classes(D):
    """('g',2D) stands for all b >= 2D."""
    return [('g', b) for b in range(1, 2 * D + 1)] + [('t', o, e) for e in range(1, D + 1) for o in range(1, e + 1)]


def next_class(cl, i, d):
    """The class after v has been informed (rules T1-T4); None if S = V."""
    if cl[1] == 1:
        return ('t', d - 1, d) if d > 1 else None
    if cl[0] == 't':
        return ('t', cl[1] - 1, cl[2]) if d == 1 else ('g', cl[1] + d - 2)
    b = cl[1] + d - 2 * i
    return ('g', b) if b else None


def allowed(cl, c, D):
    """None if the configuration cannot occur in this class.  Otherwise the largest possible number of informed
    neighbours of a further outside vertex next to an outside neighbour w of v (D: no restriction)."""
    single = any(o == e for o, e in c.inner)        # S={v_1}
    if cl[0] == 'g' and cl[1] > 1:
        b = cl[1]
        if single or c.i > b or b + c.d - 2 * c.i < 0 or (b < 2 * D and c.b_loc > b):
            return None
        return D
    # one vertex u carries the whole boundary
    if c.i > 1:
        return None
    if cl[0] == 't' and c.inner[0] != cl[1:]:
        return None
    if cl == ('g', 1) and (single or c.inner[0][0] != 1):
        return None
    if any(j != c.to_in[c.i + p] for p, (j, e) in enumerate(c.outer)):
        return None                                 # w can have no informed neighbour other than u
    return 0 if cl[1] == 1 else 1
