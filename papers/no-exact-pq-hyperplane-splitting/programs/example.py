"""The example of the report: alpha = 1/2, k = 3, n = 4, four sets of 8 points on circles.

Checks, over all lines through two points, that every three sets are split by one line and
that no line splits more than four. Writes figures/colour1.svg (the set of colour 1 before
scaling, and the number g of its points on one side of a line through the centre).
"""
import itertools, math, random

THETA = {(1, 2, 3): 10, (1, 2, 4): 30, (1, 3, 4): 50, (2, 3, 4): 70}   # degrees
TRANS = {1: (100, 105), 2: (120, 125), 3: (140, 145), 4: (160, 165)}
RATIO = 1000


def word(i):
    w = []
    for A, t in THETA.items():
        if i in A:
            w += [(t - 5, 1), (t + 5, -1)]
    return w + [(phi, 1) for phi in TRANS[i]]


def angles(i):
    return [(phi + sign * 90) % 360 for phi, sign in word(i)]


def points():
    rng = random.Random(0)
    out = []
    for i in range(1, 5):
        r = 10 ** 9 * RATIO ** (i - 1)
        for a in angles(i):
            out.append((i, round(r * math.cos(math.radians(a))) + rng.randint(-50, 50),
                        round(r * math.sin(math.radians(a))) + rng.randint(-50, 50)))
    return out


def split(a, b, c, pts):
    lo, hi = [0] * 5, [0] * 5
    on = 0
    for i, x, y in pts:
        v = a * x + b * y + c
        lo[i] += v <= 0
        hi[i] += v >= 0
        on += v == 0
    return [i for i in range(1, 5) if lo[i] >= 4 and hi[i] >= 4], on


def main():
    pts = points()
    for i in range(1, 5):
        print(f"colour {i}: point angles {angles(i)}")
    for A, t in THETA.items():
        u = (round(10 ** 12 * math.cos(math.radians(t))), round(10 ** 12 * math.sin(math.radians(t))))
        got = split(u[0], u[1], 0, pts)[0]
        print(f"line with normal {t} degrees splits colours {got}")
        assert set(A) <= set(got)
    most = bad = 0
    for (_, x1, y1), (_, x2, y2) in itertools.combinations(pts, 2):
        got, on = split(y1 - y2, x2 - x1, x1 * y2 - x2 * y1, pts)
        most = max(most, len(got))
        bad += on > 2
    print(f"points={len(pts)} max_colours_split={most} lines_with_3_points={bad}")
    assert most <= 4 and bad == 0
    figure()


def figure():
    s = ['<svg xmlns="http://www.w3.org/2000/svg" width="760" height="300" font-family="sans-serif" font-size="12">',
         '<rect width="760" height="300" fill="white"/>']
    cx, cy, r = 140, 150, 100
    s.append(f'<circle cx="{cx}" cy="{cy}" r="{r}" fill="none" stroke="#999"/>')
    s.append(f'<circle cx="{cx}" cy="{cy}" r="2" fill="black"/>')
    for a in angles(1):
        x, y = cx + r * math.cos(math.radians(a)), cy - r * math.sin(math.radians(a))
        tx, ty = cx + (r + 18) * math.cos(math.radians(a)), cy - (r + 18) * math.sin(math.radians(a))
        s.append(f'<circle cx="{x:.1f}" cy="{y:.1f}" r="4" fill="black"/>')
        s.append(f'<text x="{tx:.1f}" y="{ty + 4:.1f}" text-anchor="middle">{a}</text>')
    s.append('<text x="20" y="20">colour 1: angles of its 8 points</text>')

    def X(t):
        return 320 + t * 2.3

    def Y(g):
        return 240 - (g - 2) * 55

    s.append(f'<rect x="{X(0)}" y="{Y(4) - 3}" width="{X(180) - X(0)}" height="6" fill="#cde"/>')
    for g in (3, 4, 5):
        s.append(f'<text x="{X(0) - 14}" y="{Y(g) + 4}">{g}</text>')
    g, last = 3, 0
    for phi, sign in sorted(word(1)) + [(180, 0)]:
        s.append(f'<path d="M{X(last):.1f} {Y(g):.1f} H{X(phi):.1f} V{Y(g + sign):.1f}" fill="none" stroke="black" stroke-width="2"/>')
        g, last = g + sign, phi
    for t in (0, 10, 30, 50, 102, 180):
        s.append(f'<text x="{X(t):.1f}" y="262" text-anchor="middle" font-size="10">{t}</text>')
    s.append('<text x="320" y="20">g(theta): points of colour 1 on the side of the normal theta</text>')
    s.append('<text x="320" y="285">theta in degrees; a line through the centre splits the set where g = 4 (shaded)</text>')
    s.append('</svg>')
    open("figures/colour1.svg", "w").write("\n".join(s) + "\n")


if __name__ == "__main__":
    main()
