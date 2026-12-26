"""Controls: the games of arXiv:2611.38855v1 (Example 2.7, G3, G5, G6) and a reconstruction of the shape
described for Figure 12 of arXiv:2607.14199v1 (p.18-19).  Colors of the papers are 1-based; here 0-based."""
import os, sys; sys.path.insert(0, os.path.dirname(os.path.abspath(__file__)))
from memsat import B, memory, adam_wins
def fig1():
    b = B(3); b.v('s'); b.v('a1',0,0); b.v('a2',0,1); b.v('u',1); b.v('b1',0,0); b.v('b2',0,1); b.v('a3',0,2); b.v('bot')
    for a,c in [('s','a1'),('s','a2'),('a1','u'),('a2','u'),('u','b1'),('u','b2'),('b1','a3'),('b2','a3'),('a3','bot')]: b.e(a,c)
    return b.done('s')
def colored(b, k):
    for j in range(1,k+1): b.v('a%d'%j,0,j-1); b.v('b%d'%j,0,j-1)
def g3():
    b = B(5); b.v('s'); colored(b,5); b.v('c1',1); b.v('c2',1)
    for a,c in [('s','a1'),('s','a2'),('a1','a3'),('a2','a3'),('a2','a4'),('a3','x'),('a4','x'),('x','a5'),('x','b4'),('a5','c1'),
                ('c1','y'),('c1','b4'),('b4','z'),('z','b1'),('z','b2'),('z','b5'),('b5','c2'),('c2','b2'),('c2','b3'),('b3','b1'),('y','b3'),
                ('b1','bot'),('b2','bot')]: b.e(a,c)
    return b.done('s')
def g5():
    b = B(5); b.v('s'); colored(b,5); b.v('c',1)
    for a,c in [('s','a4'),('s','a1'),('a4','a3'),('a4','a2'),('a1','a3'),('a1','a2'),('a3','a5'),('a2','a5'),('a2','b3'),('a5','b2'),('a5','b1'),
                ('b3','b4'),('b4','c'),('b1','c'),('b2','c'),('b5','c')]: b.e(a,c)
    opt = {1:'b2 b3 b5',2:'b1 b3 b5',3:'b1 b2 b4 b5',4:'a3',5:'b1 b2 b3'}
    for i,l in opt.items():
        b.e('c','n%d'%i)
        for x in l.split(): b.e('n%d'%i,x)
    return b.done('s')
def g6():
    b = B(6); b.v('s'); colored(b,6); b.v('c',1)
    paths = ['s a2 a3 a5 a6 b4 c','s a1 a3 a5 a6 b4 c','s a1 a4 a5 a6 b2 c','s a1 a3 a5 a6 b2 c','s a2 a4 b6 b3 b1 c','s a2 a4 b5 b3 b1 c',
             's a1 a4 a5 a6 b4 c','s a2 a4 a5 a6 b4 c','s a2 a4 a5 a6 b2 c','s a1 a4 b6 b3 b1 c','s a1 a4 b5 b3 b1 c','s a2 a3 a5 a6 b2 c']
    E = set()
    for p in paths:
        p = p.split(); E |= set(zip(p, p[1:]))
    opt = {1:'a3',2:'b4 b5 b6',3:'b1 a5',4:'b2 b5 b6',5:'a6 b6',6:'b2 b4 b5'}
    for i,l in opt.items():
        E.add(('c','n%d'%i)); E |= {('n%d'%i,x) for x in l.split()}
    for a,c in sorted(E): b.e(a,c)
    return b.done('s'), E
def bose4():
    b = B(4); b.v('s'); colored(b,4); b.v('t',1)
    for a,c in [('s','a1'),('a1','a2'),('s','a3'),('a3','a4'),('a2','b3'),('a2','b4'),('a4','b1'),('a4','b2')]: b.e(a,c)
    for j in range(1,5):
        b.e('b%d'%j,'t'); b.e('t','n%d'%j)
        for i in range(1,5):
            if i != j: b.e('n%d'%j,'b%d'%i)
    return b.done('s')
if __name__ == '__main__':
    G6, E6 = g6()
    # G6 is built from its path table and option table; check that the paths from s to c are exactly the 12 of the table
    cs = [('Neider Example 2.7 (k=3, acyclic)', fig1(), 2), ('Neider G3 (k=5, acyclic)', g3(), 3), ('Neider G5 (k=5, cyclic)', g5(), 5),
          ('Neider G6 (k=6, cyclic)', G6, 6), ('shape of Bose et al. Fig. 12, reconstructed (k=4, cyclic)', bose4(), 4)]
    ok = True
    for name, g, want in cs:
        r = memory(g, 8); print('%s: Adam wins %s, memory %d (expected %d)' % (name, 'yes' if adam_wins(g) else 'no', r, want)); ok &= r == want
    print('CONTROLS OK' if ok else 'CONTROLS FAILED')
