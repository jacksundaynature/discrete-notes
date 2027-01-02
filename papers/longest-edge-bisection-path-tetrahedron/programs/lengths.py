"""The orbit lengths printed by Michaud and Korotov compared with the numbers of classes. Second implementation of the
bisection, on squared edge lengths only (median formula); it shares no code with the other programs."""
from fractions import Fraction as F
from itertools import permutations
ED = [(0,1),(0,2),(0,3),(1,2),(1,3),(2,3)]; f = frozenset; PERMS = list(permutations(range(4)))
def key(d):
    m = max(d.values()); return min(tuple(d[f((p[i],p[j]))]/m for i,j in ED) for p in PERMS)
def children(d, i, j):
    o = [x for x in range(4) if x not in (i,j)]
    for keep, gone in ((i,j),(j,i)):
        n = {f((keep,gone)): d[f((i,j))]/4, f(o): d[f(o)]}
        for x in o: n[f((keep,x))] = d[f((keep,x))]; n[f((gone,x))] = (2*d[f((i,x))]+2*d[f((j,x))]-d[f((i,j))])/4
        yield n
def orbit(d):
    seen = {key(d): d}; todo = [d]; ties = 0
    while todo:
        d = todo.pop(); m = max(d.values()); L = [e for e in ED if d[f(e)] == m]; ties += len(L) > 1
        for c in children(d, *L[0]):
            k = key(c)
            if k not in seen: seen[k] = c; todo.append(c)
    return list(seen.values()), ties
def forms(d, angle): # normal forms of Definition 2.7: AB longest, AC shortest at AB, (angle: then the smallest angle BAC)
    g = lambda a,b: d[f((a,b))]; m = max(d.values())
    c = [(a,b,x,y) for a,b,x,y in PERMS if g(a,b) == m]; s = min(g(a,x) for a,b,x,y in c); c = [z for z in c if g(z[0],z[2]) == s]
    if angle: s = min(g(b,x) for a,b,x,y in c); c = [z for z in c if g(z[1],z[2]) == s]
    return len({(g(a,x),g(b,x),g(a,y),g(b,y),g(x,y)) for a,b,x,y in c})
def nf(z1, a, r, w1, b, c, rt): # z = z1 + a sqrt(r) i, w = w1 + b sqrt(r) i, t = c sqrt(rt)
    z1,a,w1,b,c = map(F,(z1,a,w1,b,c)); D2 = b*b*r+c*c*rt
    return {f((0,1)):F(1), f((0,2)):z1**2+a*a*r, f((1,2)):(1-z1)**2+a*a*r, f((0,3)):w1**2+D2, f((1,3)):(1-w1)**2+D2, f((2,3)):(z1-w1)**2+(a-b)**2*r+c*c*rt}
half = F(1,2); al = F(3,100)
ROWS = [('family 1','21',nf(half-al,half,1,half,half,half,1)), ('family 2','22-24',nf(half,half+al,1,half,half,half,1)),
 ('family 3','23-26',nf(half,half,1,half-al,half,half,1)), ('family 4','23-26',nf(half,half,1,half,half+al,half,1)), ('family 5','7-8',nf(half,half,1,half,half,half+al,1)),
 ('Example 3.1','25',nf('190/401','10/401',842,'190/401','200/168821','210/168821',337642)),
 ('Remark 3.3 a','13',nf('1/2','1/40',442,'1/2','5/221','11/442',442)), ('Remark 3.3 b','14',nf('100/221','5/221',926,'100/221','105/102323','220/102323',102323)),
 ('Remark 3.3 c','44',nf('1/2','1/2',1,'53/100','49/100','3/5',1)),
 ('T1','39',nf('5/11','1/22',274,'21/44','49/6028','1/6028',19143421)), ('T2','37',nf('3/7','1/21',255,'10/21','31/3570','1/3570',7182245)),
 ('T3','43',nf('10/21','2/21',59,'1/2','1/59','1/2478',3331671)), ('T4','43',nf('20/41','1/41',1117,'21/41','318/45797','1/45797',1331868354)),
 ('T5','43',nf('99/200','1/200',28599,'101/200','9001/5719800','1/285990',53503323789)), ('T6','37',nf('99/200','1/200',28199,'101/200','8801/5639800','1/281990',52188255887))]
print('tetrahedron   printed length   classes   normal forms (without / with the angle rule)')
for name, pr, d in ROWS:
    S, t = orbit(d); a, b = (sum(forms(x,w) for x in S) for w in (False,True)); assert t == 0 and len(S) <= int(pr[:2].strip('-')) and int(pr.split('-')[-1]) <= a
    print(f'{name:13s} {pr:>7s} {len(S):13d} {a:10d} / {b}')
