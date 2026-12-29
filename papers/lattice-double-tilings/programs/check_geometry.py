"""Finite floating-point tests, using vertices and oriented period pairs."""
from math import hypot, pi, sqrt

h = sqrt(3) / 2
rot = complex(0.5, h)


def require(ok):
    if not ok:
        raise AssertionError("geometry check failed")


def cross(a, b):
    return (a.conjugate() * b).imag


def measure(vertices):
    area = length = 0.0
    for p, q in zip(vertices, vertices[1:] + vertices[:1]):
        area += cross(p, q) / 2
        length += abs(q - p)
    return area, length


def cut(z, s):
    t = s * z / abs(z)
    small = [s, t, -s, -t]
    large = [s, 1-s, 1+t, 1+z-t, 1+z-s, z+s, z-t, t]
    a, p = measure(small)
    b, q = measure(large)
    require(abs(a+b-z.imag) < 1e-9)
    return a, (p+q)/2


def covered_once(s):
    # In a unit square the four corner patches are L1 balls.
    for i in range(20):
        for j in range(20):
            distances = [abs((i+0.31)/20-m) + abs((j+0.57)/20-n)
                         for m in (0, 1) for n in (0, 1)]
            count = sum(d < s for d in distances) + int(min(distances) > s)
            if count != 1:
                return False
    return True


def hexagon(u, v, w):
    return measure([0, u, u+v, u+v+w, v+w, w])


def reconstruct(p, q):
    # Solve p = u+v, q = v+w in the frame of u.
    axis = (p - rot*q) / abs(p - rot*q)
    left, right = p/axis, q/axis
    b = left.imag/h
    c = right.imag/h - b
    a = left.real - b/2
    if min(a, b, c) <= 1e-8:
        return None
    u, v, w = a*axis, b*axis*rot, c*axis*rot**2
    require(abs(u+v-p) + abs(v+w-q) < 1e-9)
    return u, v, w


def periods(z):
    for i in range(-4, 5):
        for j in range(-4, 5):
            for k in range(-4, 5):
                for l in range(-4, 5):
                    if i*l-j*k == 1:
                        yield i+j*z, k+l*z


def probe(z):
    y, length = z.imag, abs(z)
    bound3 = hypot(y+h, z.real-0.5)
    bound6 = hypot(y+2*h, z.real)
    count3 = count6 = 0
    for p, q in periods(z):
        sides = reconstruct(p, q)
        if sides:
            area, perimeter = hexagon(*sides)
            require(abs(area-y) < 1e-10*y and perimeter/2 >= bound3-1e-9)
            count3 += 1
        sides = reconstruct((p+q)/2, q)
        if sides:
            u, v, w = sides
            first = hexagon(0.6*u, v, w)
            second = hexagon(1.4*u, v, w)
            require(abs(first[0]+second[0]-y) < 1e-10*y)
            require((first[1]+second[1])/2 >= bound6-1e-9)
            count6 += 1
    for s in (0.374, 5/13, 0.389):
        area, cost = cut(z, s)
        require(abs(area/y - 2*s*s/length) < 1e-10)
        require(abs(cost - (1+length+4*s*(sqrt(1+y/length)-1))) < 1e-9)
        require(cost < min(bound3+sqrt(2*(pi-2*h)*area), bound6))
    return count3, count6


def main():
    lattices = [complex(i/32, sqrt(1-(i/32)**2)+dy)
                for i in range(17) for dy in (0, 0.01, 0.2, 1, 5, 99, 9999)]
    counts = [probe(z) for z in lattices]
    print("Lattices:", len(lattices), "oriented bases per lattice:", len(list(periods(1j))))
    print("Positive reconstructions (one hexagon, two hexagons):",
          sum(a for a, b in counts), sum(b for a, b in counts))
    require(covered_once(5/13) and not covered_once(0.55))
    print("Square coverage: 5/13 passes, 0.55 fails as expected.")
    area, cost = cut(rot, 0.35)
    r = sqrt(2*area/(pi-2*h))
    require(r/sqrt(3) < 1/sqrt(3))
    require(sqrt(3) + pi*r - sqrt(3)*r < cost)
    print("Triangular lattice: cut 0.35 loses to a rounded triangle.")
    area, cost = cut(0.5+1.5j, 0.45)
    u, v, w = reconstruct((0.5+1.5j-1)/2, -1)
    scale = (area/h-abs(v)*abs(w))/(abs(v)+abs(w))
    require(0 < scale < 2*abs(u))
    a, p = hexagon(scale*u/abs(u), v, w)
    b, q = hexagon((2-scale/abs(u))*u, v, w)
    require(abs(a-area) < 1e-10 and abs(a+b-1.5) < 1e-10 and (p+q)/2 < cost)
    print("Skew lattice: cut 0.45 loses to two straight hexagons.")


main()
