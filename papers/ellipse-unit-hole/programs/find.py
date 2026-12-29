"""Optional floating-point search. Only the emitted integers enter the proof."""
import numpy as np

def find(s, p, pure, even, n=32):
    w = np.exp(2j*np.pi*np.arange(512)/512)
    z = 9*w+s/w-p
    h = 9*w-s/w
    k = np.arange(1, n+1)
    regular = (z[:, None]/9)**k
    inverse = z[:, None]**(-k)
    project = np.real if even else np.imag
    modes = project(w[:, None]**np.arange(int(not even), n+1))
    q = .09 if (s == 1) == even else .127
    for _ in range(10):
        b = q if pure else 0.
        factors = (k+b)/(k-b) * (1 if even else -1) / 9.**k
        value = project(regular + factors*inverse)
        flux = project((h/z)[:, None]*k*(regular - factors*inverse))
        if even:
            value = np.column_stack((1-b*np.log(abs(z)), value))
            flux = np.column_stack((-b*(h/z).real, flux))
        mass = abs(h)[:, None]*value
        matrix = modes.T @ (flux-q*mass)
        one = int(even)
        sub = np.arange(n+one) != one
        coeff = np.ones(n+one)
        coeff[sub] = np.linalg.solve(matrix[sub][:, sub], -matrix[sub, one])
        q = np.dot(modes[:, one], flux.dot(coeff))/np.dot(modes[:, one], mass.dot(coeff))
    if not even:
        coeff = np.r_[0., coeff]
    return [round(q*10**16)] + [round(x*10**40) for x in coeff]

if __name__ == "__main__":
    for s, num, den in [(1,0,1), (1,4,5), (1,1,1), (1,3,2), (1,3,1), (-1,1,1)]:
        for pure in (0,1):
            if pure and num > den:
                continue
            for even in (0,1):
                print(s, num, den, pure, even, *find(s,num/den,pure,even))
