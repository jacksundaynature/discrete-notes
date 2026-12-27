"""Small checks by enumeration, with integer weights."""
from functools import lru_cache
from itertools import permutations, product
import sys


def minor_test(board, num, den):
    n = len(board)
    cells = [(i,j) for i,row in enumerate(board) for j in row]
    vertices = tuple(range(n))

    @lru_cache(None)
    def weight(rows, cols):
        # Scale each surviving entry by den.
        return sum(product_weight(rows, sigma) for sigma in permutations(cols))

    def product_weight(rows, sigma):
        w = 1
        for i,j in zip(rows, sigma):
            w *= den - num*(j in board[i])
        return w

    def omit(*indices):
        return tuple(x for x in vertices if x not in indices)

    full = weight(vertices, vertices)
    for i,j in cells:
        a = sum(k==i or l==j for k,l in cells)
        base = (n*den-num*a)*weight(omit(i),omit(j))
        linear = quadratic = 0
        for k,l in product(omit(i),omit(j)):
            w = weight(omit(i,k),omit(j,l))
            x,y,z = l in board[i], j in board[k], l in board[k]
            linear += z*w
            quadratic += (x*y-z*(x+y))*w
        assert full == base+num*den*linear+num*num*quadratic
    print('Insertion identity', n, num, den, len(cells), full)


def orientation():
    # Two squares with different sums of squared line degrees.
    n = 6
    indices = range(n)
    for f in permutations(indices):
        # Addition modulo six and the direct product of orders two and three.
        a = [[all((i+j)%n != f[3*((i//3+k//3)%2)+(i+k)%3]
                  for i in indices) for k in indices] for j in indices]
        rows = list(map(sum,a))
        cols = list(map(sum,zip(*a)))
        if sorted(rows)==sorted(cols) or sum(x*x for x in rows)==sum(x*x for x in cols):
            continue
        print('Labelling', ''.join(map(str,f)), 'degrees', rows, cols)
        # Use p=1/3, c=5/6. Scale K by 36 and T by 36^2.
        def statistic(g, same):
            h = [[6*x-5 for x in row] for row in g]
            cost = sum((sum(x*y for x,y in zip(u,v))-9*n-8*n*(i==j))**2
                       for i,u in enumerate(h) for j,v in enumerate(h))
            lines = g if same else zip(*g)
            return cost + 18*n*sum((6*sum(line)-2*n)**2 for line in lines)
        at = list(zip(*a))
        for same in [True,False]:
            x,y=statistic(a,same),statistic(at,same)
            print('Same side' if same else 'Opposite side', x,y)
            assert (x==y)==(not same)
            if same and sys.argv[1:]==['same']:
                if x!=y:
                    sys.exit('Same-side correction fails under transpose')
        return
    raise AssertionError('No asymmetric example found')


def small():
    perms=list(permutations(range(3)))
    latin=[s for s in product(perms,repeat=3) if all(len(set(col))==3 for col in zip(*s))]
    partial=((0,1,None),(1,0,2),(None,2,0))
    assert len(latin)==12
    assert all(any(s[i][j]==partial[i][j] for i,j in product(range(3),repeat=2)) for s in latin)
    for board,expected in [(partial,0),([[None]*3]*3,36)]:
        count=sum(all((pi[i]+rho[j])%3!=board[i][j] for i,j in product(range(3),repeat=2))
                  for pi,rho in product(perms,repeat=2))
        assert count==expected
        print('Order three, avoiding pairs', count)
    assert all(5*((i+j)%2)+(x+y)%5 != 2*((x+y)%5)+(i+j+1)%2
               for i,j,x,y in product(range(2),range(2),range(5),range(5)))
    print('Order ten, all 100 cells passed')


orientation()
small()
minor_test([{i,i^1,(i+1)%8,(i+3)%8} for i in range(8)],1,2)
minor_test([{0,2},{1},{2,3,5},{1,4},{1,2,4,5},{0,3}],2,3)


def rectangles():
    # Form actual unions, keeping the two opposite intersections separate.
    for n in range(2,10):
        boards = [[{(r,(r+i-j)%n) for r in range(n)} for j in range(n)] for i in range(n)]
        for i,k in permutations(range(n),2):
            for choice in ((0,3),(0,1,2),(0,1,2,3)):
                d=len(choice)
                overlaps=0
                for j,l in permutations(range(n),2):
                    cells=[boards[i][j],boards[i][l],boards[k][j],boards[k][l]]
                    union=set().union(*(cells[a] for a in choice))
                    h=d*n-len(union)
                    overlaps+=h
                    twice=sum(sum(r==x or s==y for x,y in union) for r,s in union)
                    exact=n*twice-len(union)**2
                    low=sum(sum(x==r for x,y in union)==d-2 for r in range(n))
                    low+=sum(sum(y==s for x,y in union)==d-2 for s in range(n))
                    coeff=2*d-3
                    if sys.argv[1:]==['overlap']:
                        coeff+=1
                    if exact!=d*(d-1)*n*n-coeff*n*h-h*h+2*n*low:
                        sys.exit('Double-edge coefficient rejected')
                assert overlaps==(2 if d==4 else 1)*n*n
    print('All indicated cyclic rectangles, orders 2 through 9 passed')


rectangles()
