"""Supplementary double precision point-source method. No input from the proof."""
import numpy as np

def modes(r, R, p, n, pure):
    w = np.exp(2j*np.pi*np.arange(n)/n)
    z = r*w.real + 1j*R*w.imag
    normal = R*w.real + 1j*r*w.imag
    normal /= abs(normal)
    # Log sources on an exterior confocal ellipse and inside the hole.
    factor = np.exp(26/n)
    sources = (r+R)*factor*w/2 + (r-R)/factor/w/2
    points = np.r_[z, p+w]
    poles = np.r_[sources, p+w/factor]
    delta = points[:,None] - poles
    trace = np.log(abs(delta))
    flux = (np.r_[normal,-w][:,None]/delta).real
    if not pure:
        trace[n:] = 0
    vals = np.linalg.eigvals(np.linalg.solve(flux+trace,trace))
    chosen = vals[vals.real > .5]
    if max(abs(chosen.imag)) > 1e-7:
        raise ValueError("complex low eigenvalue")
    ordered = np.sort(1/chosen.real-1)
    if abs(ordered[0])>1e-6:
        raise ValueError("constant mode")
    return ordered[1:3]

if __name__ == "__main__":
    for r,R,points in [(8,10,[0,.8j,1j,1.5j,3j,1]),(3,8.33,[1.9,2.5j,1,1j])]:
        for p in points:
            for n in ((512,768,1024) if p == 1.9 else (128,256,512)):
                vals = [*modes(r,R,p,n,True),*modes(r,R,p,n,False)]
                print(r,R,p,n,*("%.10f"%x for x in vals))
    for n in (128,256,512):
        v = modes(8,8,0,n,False)
        exact = 63/520
        if max(abs(v-exact)) > 1e-7:
            raise ValueError("annulus test")
        print("annulus",n,*("%.10f"%x for x in v))
    print("PASS")
