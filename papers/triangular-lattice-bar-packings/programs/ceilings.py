"""Proposition 15 (integers only). Reads data/ceilings.json: periods (C,0), (A,B) in the coordinates i, j of the windows W_t(i,j), and positions [d, e, x, y].
For q = 3 and 4 every position is realized by a bar of K = m*q cells, and it is checked from the definition, with cells, that every window
W_t(i,j) of every type meets a bar of another direction. Control: each position in turn is left out."""
import json, os
from fractions import Fraction as F
from lemma import discrete, V
HERE = os.path.dirname(os.path.abspath(__file__))

def realize(d, e, x, y, q):
    a0, b0 = {1: (x, y), 2: (y, x), 3: (x+y, y)}[d]
    for a in range(q*a0-2*q, q*a0+2*q+1):
        for b in range(q*b0-2*q, q*b0+2*q+1):
            if discrete(d, a, b, q) == (x, y, e): return a, b
    raise ValueError

def missed(m, q, C, A, B, P):
    def red(x, y): u = y//(B*q); return (x-u*A*q) % (C*q), y-u*B*q      # cells modulo the periods q(C,0), q(A,B)
    S = set()
    for d, e, x, y in P:
        a, b = realize(d, e, x, y, q)
        for u in range(m*q): S.add((d, red(a+u*V[d][0], b+u*V[d][1])))
    n = 0
    for t in V:
        for i in range(C):
            for j in range(B):
                n += not any((d, red(i*q+u*V[t][0], j*q+(t > 1)+u*V[t][1])) in S for u in range(m*q) for d in V if d != t)
    return n

if __name__ == '__main__':
    for name, z in json.load(open(os.path.join(HERE, '..', 'data', 'ceilings.json'))).items():
        m, C, A, B, P = int(name[2:]), z['C'], z['A'], z['B'], z['positions']
        r = [missed(m, q, C, A, B, P) for q in (3, 4)]; c = [missed(m, 3, C, A, B, P[:i]+P[i+1:]) for i in range(len(P))]
        print('ceiling m %d: D %d n %d value %s, windows missed %s, one position left out: missed %d to %d' % (m, C*B, len(P), F(m*m*len(P), C*B), r, min(c), max(c)), flush=True)
