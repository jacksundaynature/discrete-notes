"""Numerical cross-check using the coordinate equations and Jacobi initial data."""
from math import acos, cos, pi, sin, sqrt
from scipy.integrate import solve_ivp
from scipy.optimize import brentq


def profile(s, state, c):
    x, dx, y, dy, z, dz = state[:6]
    h = dz / z
    result = [dx, -h*dx - 2*x, dy, -h*dy - 2*y, dz, (1-dz**2)/z - 2*z]
    for i in range(6, len(state), 2):
        u, du = state[i:i+2]
        k = (i-6)//4
        result.extend([du, -h*du - (2 + 2*c*c/z**4 - k*k/z**2)*u])
    return result


def contact(s, state, c):
    return state[2]*state[5] - state[4]*state[3]


contact.terminal = True
contact.direction = 1


def endpoint(a, modes=False):
    initial = [sqrt(0.5-a), 0, 0, 1, sqrt(0.5+a), 0]
    if modes:
        initial += [1, 0, 0, 1]*4
    sol = solve_ivp(profile, (0, pi/2), initial, method="DOP853",
                    args=(sqrt(0.25-a*a),), events=contact,
                    rtol=2e-12, atol=2e-14)
    assert sol.status == 1
    return sol.t[-1], sol.y[:, -1]


def radius(a):
    return acos(endpoint(a)[1][0])


def check(a):
    s, data = endpoint(a, True)
    x, dx, y, dy, z, dz = data[:6]
    c = sqrt(0.25-a*a)
    h = x / sqrt(1-x*x)
    assert abs(h - dz/z) < 2e-9
    assert abs(dx + sqrt(1-x*x)) < 2e-9
    assert abs(z*z - 0.5 - a*cos(2*s)) < 2e-9
    assert s > acos(-2*a)/2
    if a > 0:
        assert z*z < 2*c*c
    assert abs(dz + a*sin(2*s)/z) < 2e-9
    defects = []
    for i in range(6, len(data), 4):
        u, du, v, dv = data[i:i+4]
        assert abs(z*(u*dv-v*du) - sqrt(0.5+a)) < 2e-7
        defects.append((du-h*u, dv-h*v))
    assert abs(defects[1][1]) < 2e-9
    assert abs(defects[1][0]) > 1e-3
    assert abs(defects[0][1]) > 1e-3
    assert all(min(pair) > 0 for pair in defects[2:])
    # A reversed conormal sign and a frequency shift must both fail.
    if a > 0:
        assert abs(data[13]+h*data[12]) > 1e-3
    assert abs(defects[2][1]) > 1e-3
    if a == 0:
        assert abs(s-pi/(2*sqrt(2))) < 2e-10
        assert abs(defects[0][0]+2*sin(2*s)) < 2e-9
        assert abs(defects[0][1]-cos(2*s)) < 2e-9
        return
    step = 1e-6
    slope = (radius(a+step)-radius(a-step))/(2*step)
    assert abs(defects[0][0]/(2*c) + c*slope/z**2) < 3e-6
    assert abs(defects[0][1]*(-2*a/sqrt(0.5+a)) - (2*c*c/z**2-1)/z) < 2e-8


for parameter in (0, 0.01, 0.1, 0.25, 0.35, 0.4, 0.45, 0.48, 0.49):
    check(parameter)
print("Numerical shooting passed for a = 0, .01, .1, .25, .35, .4, .45, .48, .49")
print("Even and odd data for k = 0, 1, 2, 3. Reversed Robin sign and wrong frequency rejected.")
print("Moving-endpoint finite differences checked for the eight positive parameters.")


def even_trace(a):
    state = endpoint(a, True)[1]
    return state[7] - state[5]*state[6]/state[4]


# Locate one approximate critical point by the even radial equation alone.
candidate = brentq(even_trace, 0.35, 0.4, xtol=1e-12)
check(candidate)
assert abs(even_trace(candidate)) < 1e-8
assert abs(radius(candidate+1e-6)-radius(candidate-1e-6)) < 2e-12
assert radius(candidate) > max(radius(candidate-0.001), radius(candidate+0.001))
print("Additional shooting zero in (.35, .40): even trace and radius slope near zero.")
