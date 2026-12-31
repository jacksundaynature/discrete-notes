"""Finite checks using strict half-planes and integer vertical sections."""
from math import gcd


def require(test):
    if not test:
        raise AssertionError("unexpected geometry result")


def direct(b):
    # Inverse coordinates give 3x=2n1+n2, 3y=n1-n2.
    # Each n_i lies between b_i-N and b_i.
    a, c, d = b
    n = sum(b)
    center_x = (2*a+c)//3
    center_y = (a-c)//3
    inside = set()
    closed = 0
    for x in range(center_x-n, center_x+2):
        for y in range(center_y-n, center_y+n+1):
            margin = min(a-x-y, c-x+2*y, d-y+2*x)
            closed += margin >= 0
            if margin > 0:
                inside.add((x, y))
    return inside, closed


def span(vertices, u, v):
    projections = [x*u+y*v for x, y in vertices]
    return max(projections)-min(projections)


def triangle(b):
    vertices = []
    for i in range(3):
        normals = list(b)
        normals[i] -= sum(b)
        a, c, _ = normals
        vertices.append((2*a+c, a-c))  # scaled by three
    return vertices


def count_by_columns(vertices):
    # Counterclockwise integral triangle. Each directed edge gives a strict bound.
    xs = [x for x, y in vertices]
    total = 0
    for x in range(min(xs)+1, max(xs)):
        lower, upper = [], []
        for (a, b), (c, d) in zip(vertices, vertices[1:]+vertices[:1]):
            dx = c-a
            numer = b*dx+(d-b)*(x-a)
            if dx > 0:
                lower.append(numer//dx+1)
            elif dx < 0:
                upper.append(-((-numer)//dx)-1)
        total += max(0, min(upper)-max(lower)+1)
    return total


def comparisons():
    directions = [(i, j) for i in range(-8, 9) for j in range(-8, 9) if i or j]
    total = 0
    for n in range(3, 121):
        counts = []
        for a in range(3):
            for c in range(3):
                b = (a, c, n-a-c)
                points, closed = direct(b)
                vertices = triangle(b)
                require(min(span(vertices, *u) for u in directions) == 2*n)
                require(closed > len(points))
                counts.append(len(points))
                total += 1
        j = (n*n-3*n+5)//6
        require(sorted(counts) == [j]*6+[j+int(n%3 == 0)]*3)
        if n <= 12:
            print(n, min(counts), max(counts))
    require(direct((0,1,5))[0] == {(-2,-1),(-1,0),(-2,0)})
    require(len(direct((0,0,9))[0]) == 10)
    require(len(direct((0,1,8))[0]) == 9)
    print("N min max above; triangles checked:", total)
    print("Rejected closed counts in all cases and translation invariance at N=9.")


def tilted():
    for p in range(1, 81):
        m = 3*p*p
        vertices = [(-m-p, -m+p), (m-p, -2*p), (2*p, m+p)]
        for u in [(1,0), (0,1), (1,-1)]:
            require(span(vertices, *u) == 2*m)
        twice_area = sum(x*v-y*u for (x,y),(u,v) in
                         zip(vertices,vertices[1:]+vertices[:1]))
        boundary = sum(gcd(abs(x-u),abs(y-v)) for (x,y),(u,v) in
                       zip(vertices,vertices[1:]+vertices[:1]))
        g = count_by_columns(vertices)
        require(2*g == twice_area-boundary+2)
        threshold = ((3*m+1)**2-3*(3*m+1)+5)//6
        if p == 1:
            require(g == 10 and threshold == 12)
            print("Rejected the zero-error transition at p=1:", g, "<", threshold)
        else:
            require(g >= threshold)
        if p in (1, 2, 5, 10, 20, 40, 80):
            print(p, m, twice_area, 2*g-twice_area)
    print("p m twice_area twice_discrepancy above; tilted triangles checked: 80")


comparisons()
tilted()
