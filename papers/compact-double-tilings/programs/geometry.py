"""Floating-point polygonal checks independent of the sign certificates."""
from math import cos, sin, pi, sqrt, dist, fsum

steps = 4096
h = 12**0.25


def measure(vertices):
    edges = list(zip(vertices, vertices[1:] + vertices[:1]))
    area = fsum(a*d-b*c for (a,b),(c,d) in edges)/2
    length = fsum(dist(a,b) for a,b in edges)
    return area, length


def require_close(value, target):
    if abs(value - target) > 3e-8:
        raise ValueError("inconsistent geometry")


def reject(value, target):
    try:
        require_close(value, target)
    except ValueError:
        return
    raise AssertionError("incorrect control accepted")


def arc(center, radius, start, sweep):
    a, b = center
    return [(a + radius*cos(start + sweep*j/steps),
             b + radius*sin(start + sweep*j/steps)) for j in range(steps+1)]


def decoration(x):
    radius = sqrt(2*x/(pi-sqrt(3)))
    side = sqrt(2*(1+x)/(3*sqrt(3)))
    points = [(radius*cos(2*k*pi/3)/sqrt(3), radius*sin(2*k*pi/3)/sqrt(3))
              for k in range(3)]
    boundary = []
    for k in range(3):
        center = points[k-1]
        start = (4*k+1)*pi/6
        segment = arc(center, radius, start, pi/3)
        require_close(dist(segment[0], points[k]), 0)
        require_close(dist(segment[-1], points[(k+1)%3]), 0)
        boundary.extend(segment[:-1])
    area, length = measure(boundary)
    flat = side - 2*dist((0,0), points[0])
    assert flat > 0
    require_close(area, x)
    require_close(1+x-2*area, 1-x)
    bulk = 3*flat + 2*length
    mixed = (bulk + h*sqrt(1-x))/2
    baseline = h + sqrt(2*(pi-sqrt(3))*x)
    assert mixed < baseline
    print(f"triangle {x:.6f}  saving {baseline-mixed:.10f}")


def flower(x):
    spacing = sqrt(2*(1+5*x)/sqrt(3))
    radius = sqrt((1-x)/(6-pi))
    v = (spacing/2, spacing/(2*sqrt(3)))
    curve = arc((radius*(1+sqrt(3)/2), radius/2), radius, pi, pi/6)
    assert all(0 < a < spacing/2 and -1e-12 < b <= a/sqrt(3)+1e-12
               for a,b in curve)
    mirror = [(spacing-a,b) for a,b in reversed(curve)]
    large = 12*abs(measure([(0,0)] + curve)[0])
    small, perimeter = measure([v] + curve + mirror)
    require_close(large, 1-x)
    require_close(small, x)
    central_length = 12*fsum(dist(a,b) for a,b in zip(curve,curve[1:]))
    cost = (central_length + 6*perimeter)/2
    formula = (3+2*sqrt(3))*spacing + (2*pi-12)*radius
    require_close(cost, formula)
    mixed = (cost + 5*h*sqrt(1-x))/6
    baseline = 2 + 2*sqrt(x*(pi/3+1-sqrt(3)))
    print(f"flower   {x:.6f}  saving {baseline-mixed:.10f}")
    if x == .1048:
        reject(cost-3*(spacing-2*radius), formula)
        reject(6*x+1-x, 1)
        assert mixed < baseline < h*(sqrt(x)+sqrt(1-x))
    if x == .11:
        reject(min(mixed, baseline), mixed)
    return baseline-mixed


for sample in [.001, .02, .0376, .06225]:
    decoration(sample)
for sample in [.07, .073, .10, .10454, .1048, .10507, .10508, .11, .17]:
    saving = flower(sample)
    assert (saving > 0) == (.073 <= sample <= .10507)
print("Rejected missing bridges, incorrect period area and false saving at 0.11")
