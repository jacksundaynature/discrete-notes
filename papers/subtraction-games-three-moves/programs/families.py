"""Certificates for the 13 word families of Theorems 1 and 2, controls, and comparison with exact values.

Usage: clang -O2 -o lp lp.c ; python3 families.py      (standard library only; certlib.py in the same folder)
A part (w,x,y) is the word w repeated x*q+y times."""
import subprocess, os
from certlib import cert, expand, Bad
HERE = os.path.dirname(os.path.abspath(__file__))
B, D, A, C, E, F = '00011100211', '00211', '32223032100311', '000111222330221', '02213', '022130221'
J, K, G = '0011021', '0001110221', '00110011021'
L = lambda w: [(w, 0, 1)]
R = lambda w, y=0, x=1: [(w, x, y)]
FAM = {  # name: (a, b, r, qmin, U, V)
 '3,8 r=0':  (3, 8, 0, 2, R(B)+L(A)+R(B,-1)+L(D+F)+R(B,-1)+L(D+D+E), L(D+D)+R(B,-2)+L(D*3)),
 '3,8 r=1':  (3, 8, 1, 1, R(B)+L(E), L(D+D)+R(B,-1)+L(D)),
 '3,8 r=2':  (3, 8, 2, 1, [], R(B)+L(D)),
 '3,8 r=4':  (3, 8, 4, 1, [], R(B)+L('000111202313')),
 '3,8 r=5':  (3, 8, 5, 1, [], R(B)+L('0001112223332')),
 '3,8 r=6':  (3, 8, 6, 1, R(B)+L(C+D)+R(B)+L(F)+R(B)+L(D+E), L(D+D)+R(B,-1)+L(D+D)),
 '3,8 r=7':  (3, 8, 7, 1, R(B)+L('00011102213'), L(D+D)+R(B)),
 '3,8 r=9':  (3, 8, 9, 0, [], R(B,1)+L('3'+D)),
 '3,8 r=10': (3, 8, 10, 0, [], R(B,1)+L('3202313')),
 '2,5 r=0':  (2, 5, 0, 2, R(J)+L('32203103'), L('1')+R(J,-1)+L('02102102')),
 '2,5 r=4':  (2, 5, 4, 1, R(J)+L('0011223'), L('021021')+R(J)),
 '3,7 r=2':  (3, 7, 2, 1, R(K,-1)+L('000111022'), R('10021',1,2)),
 '2,9 r=0':  (2, 9, 0, 3, R(G)+L('3223322031031')+R(G,-1)+L('001102102132230210011021')+R(G,-2)
              +L('001102100110210213021021')+R(G,-2)+L('0011021001102100110210213'),
              L('0210011021')+R(G,-3)+L('0011021001102100110210011')),
}
def exact(a, b, c0, c1, step=1):
    out = subprocess.run([os.path.join(HERE, 'lp'), *map(str, (a, b, c0, c1, step))], capture_output=True, text=True, check=True).stdout
    return {int(x.split()[0]): tuple(map(int, x.split()[1:])) for x in out.splitlines()}
def theorem1(c):
    ex = {11: (0,54), 22: (87,5), 12: (16,5), 17: (72,5)}
    if c in ex: return ex[c]
    r = c % 11
    if r in (0, 6): return 3*c+21, c+3
    if r in (1, 7): return c+4, c+3
    return 0, c+3 if r == 2 else 11 if r in (3, 8) else c+8
total = 0
for name, (a, b, r, qm, U, V) in FAM.items():
    res = cert(a, b, r, qm, U, V); print(f'{name:9s} (Q, intervals, tests) = {res}')
    if name.startswith('3,8'): total += res[2]
print('tests for {3,8}:', total)
tot = rej = 0
for name, (a, b, r, qm, U, V) in FAM.items():
    for part in (0, 1):
        T = (U, V)[part]
        for i, (w, x, y) in enumerate(T):
            for j in range(len(w)):
                T2 = T[:i] + [(w[:j] + str((int(w[j])+1) % 4) + w[j+1:], x, y)] + T[i+1:]; tot += 1
                try: cert(a, b, r, qm, *((T2, V) if part == 0 else (U, T2)), symonly=True)
                except Bad: rej += 1
print('control, one letter changed:', tot, 'rejected by the endpoint test:', rej)
v = exact(3, 8, 9, 3000); print('{3,8,c}, 9 <= c <= 3000: values', len(v), 'different', sum(v[c] != theorem1(c) for c in v))
print('{3,8,c}, c = 1..8:', exact(3, 8, 1, 8))
for a, b, r, q0, f in ((2,5,0,2,lambda c:(c+8,c+2)), (2,5,4,1,lambda c:(c+3,c+2)), (3,7,2,1,lambda c:(c-3,5)), (2,9,0,4,lambda c:(4*c+31,c+2))):
    h = a+b; v = exact(a, b, h*q0+r, h*200+r, h); print((a, b), 'r =', r, 'q =', q0, 'to 200: values', len(v), 'different', sum(v[c] != f(c) for c in v))
print('{2,9,33}:', exact(2, 9, 33, 33)[33], ' {2,5,7}:', exact(2, 5, 7, 7)[7])
