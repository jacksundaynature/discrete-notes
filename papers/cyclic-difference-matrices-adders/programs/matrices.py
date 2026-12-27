"""Direct cyclic tests of the source controls and a small coset development."""
from itertools import combinations, product


def matrix_check(n, rows):
    target = list(range(n))
    if sorted(w % n for col,w in rows) != target:
        return False
    for added in (0,1):
        cols = [(a,b,c+added*w,d+added*w) for (a,b,c,d),w in rows]
        for i,j in combinations(range(4),2):
            if sorted((v[i]-v[j])%n for v in cols) != target:
                return False
    return True


def admissible(n, points):
    tests = list(zip(*[x[:3] for x in points]))
    for i,j,k in product((1,-1), repeat=3):
        tests.append([z+i*a+j*b+k*c for a,b,c,z in points])
    return len(tests)==11 and all(sorted(t%n for t in test)==list(range(n)) for test in tests)


def test(n,points):
    rows = [((a,-a,z-b-c,z+b-c),2*c) for a,b,c,z in points]
    if not admissible(n,points) or not matrix_check(n,rows):
        raise AssertionError("invalid list")
    corruptions = [rows[:-1]+rows[:1], [(col,0) for col,w in rows],
                   [(col,col[1]-col[0]) for col,w in rows]]
    for bad in corruptions:
        if matrix_check(n,bad):
            raise AssertionError("corrupt matrix accepted")
    print(n, "OK, 11 forms and 6 + 6 differences plus adder, 3 corruptions rejected")


seeds = {
    27: [(2,3,10,8),(4,8,20,6),(6,22,12,8),(9,11,14,1)],
    45: [(17,18,11,2),(15,37,10,14),(12,26,14,14),(21,29,7,10),
         (22,9,25,0),(4,13,39,2),(2,3,5,0)]
}
for n,base in seeds.items():
    points = set()
    for a,b,c,z in [(0,1,-1,0)]+base:
        for x,y,t,h in [(a,b,c,z),(-a,-c,-b,-z)]:
            for _ in range(3):
                points.add((x%n,y%n,t%n,h%n))
                x,y,t,h = y,t,x,h+n//3
    test(n,sorted(points))

# A small example of development with residue group Z/5 and field F_13.
# Each residue gets field multipliers 1 and 2 in the negative list.
squares = {x*x%13 for x in range(1,13)}
if squares & {2*x%13 for x in squares}:
    raise AssertionError("cosets collide")


def develop(second):
    positive = [(r,t) for r in range(5) for t in (0,1,second)]
    negative = [(r,t) for r in range(5) for t in (1,second)]
    positive.extend((r,t*h) for h in squares-{1} for r,t in negative)
    def crt(r,t):
        return next(x for x in range(65) if x%5==r and x%13==t%13)
    return [(crt(r,t),crt(r,2*t),crt(r,4*t),0) for r,t in positive]


test(65,develop(2))
if admissible(65,develop(4)):
    raise AssertionError("accepted two squares")
print("Rejected: both representatives in the square coset")
