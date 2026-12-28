"""Exact tensor-product energy and trace forms on a periodic cylinder."""
from fractions import Fraction as Q


def matrix(n):
    return [[Q(0) for _ in range(n)] for _ in range(n)]


def positive_semidefinite(a):
    # Schur elimination. A zero diagonal requires a zero residual row.
    for i, row in enumerate(a):
        if row[i] < 0:
            return False
        if not row[i]:
            if any(row[i+1:]):
                return False
            continue
        for j in range(i+1, len(a)):
            if row[j]:
                factor = row[j] / row[i]
                for k in range(j, len(a)):
                    a[j][k] -= factor * row[k]
    return True


def cylinder(root, mode, bridge, omit_mass=False, double_target=False):
    H = root*root
    delta = (1 - Q(1, root)) / (2*H)
    tau = Q(1, H**4)
    w = delta / H
    s = [0, tau, delta, 1-delta, 1-tau, 1]
    y = [0, w, Q(1, 4), Q(1, 2), 1]
    m = len(y)-1
    size = len(s)*m
    a = matrix(size)
    mean = [Q(0)] * size
    target = Q(H**2, 2) if mode == 0 else H*(1-Q(2, root))*mode/2
    if double_target:
        target *= 2
    for i, ds in enumerate(b-a for a, b in zip(s, s[1:])):
        for j, dy in enumerate(b-a for a, b in zip(y, y[1:])):
            high = i in (1, 3) or (bridge and i == 2 and j == 0)
            base = H**4 if high else (1 if i in (0, 4) else 0)
            potential = mode*H**2 if high and not omit_mass else 0
            nodes = [(x, z, (i+x)*m + (j+z)%m)
                     for x in range(2) for z in range(2)]
            for x, z, r in nodes:
                boundary = i+x in (0, len(s)-1)
                if boundary:
                    mean[r] += dy/2
                for xx, zz, c in nodes:
                    mx = ds * (2 if x == xx else 1)/6
                    my = dy * (2 if z == zz else 1)/6
                    kx = (1 if x == xx else -1)/ds
                    ky = (1 if z == zz else -1)/dy
                    a[r][c] += base*(kx*my + mx*ky) + potential*mx*my
                    if boundary and x == xx:
                        a[r][c] -= target*my
    if mode == 0:
        for r in range(size):
            for c in range(size):
                a[r][c] += target*mean[r]*mean[c]/2
    return a


def require_psd(a):
    if not positive_semidefinite(a):
        raise ValueError("negative direction")


def expect_failure(a):
    try:
        require_psd(a)
    except ValueError:
        return
    raise RuntimeError("negative control escaped")


expect_failure(cylinder(4, 0, True, double_target=True))
print("H=16: doubled mode-zero target rejected")
for j in range(4, 13):
    H = j*j
    for mode in (0, 1, 2, 3, 4):
        require_psd(cylinder(j, mode, True))
    expect_failure(cylinder(j, 0, False))
    expect_failure(cylinder(j, 1, True, omit_mass=True))
    print(f"H={H}: modes 0..4 passed; controls rejected")
