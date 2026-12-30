"""Numerical cross-check without eliminating any unknowns in (S)."""
import mpmath as mp

mp.mp.dps = 85
t = mp.mpf("0.5")


def equations(w0, w1, w2, b, c, h, scale):
    def q(x):
        return scale*((x*x-c*c)**2 + h*(x+c)**2)

    return (w0+w1+w2-1, -c*w0+t*w1+b*w2,
            c*c*w0+t*t*w1+b*b*w2-1, c**4*w0+t**4*w1+b**4*w2-K,
            q(t)-1, q(b)-1, scale*(4*b*(b*b-c*c)+2*h*(b+c)))


for budget, expected in [("1.25", "negative threshold"), ("1.5", "interior"),
                         ("2", "interior"), ("3", "interior"), ("4", "negative far")]:
    K = mp.mpf(budget)
    start = tuple(map(mp.mpf, ["0.3", "0.4", "0.3", "0.95", "1.6", "1.2", "0.09"]))
    sol = mp.findroot(equations, start, tol=mp.mpf("1e-145"), maxsteps=60)
    w0, w1, w2, b, c, h, scale = sol
    err = max(map(abs, equations(*sol)))
    gap = abs(scale*(c**4+h*c*c+h-2*c*c+K)-w1-w2)
    if not (err < mp.mpf("1e-65") and gap < mp.mpf("1e-65")
            and t < b < c and h > 0 and scale > 0 and w0 > 0):
        raise RuntimeError("equation or sign failure")
    signs = "negative threshold" if w1 < 0 else "negative far" if w2 < 0 else "interior"
    if signs != expected or (w1 < 0 and w2 < 0) or w1*w2 == 0:
        raise RuntimeError("weight control failed")
    print("kappa", budget, signs)
    for name, value in zip(("w0", "w1", "w2", "b", "c", "k2", "lambda4", "w1+w2"), [*sol, w1+w2]):
        print(name, mp.nstr(value, 28))
print("All five residuals and absolute gaps below 1e-65")
