"""Direct period integration and independent limiting systems."""
from math import pi, sqrt, cos, sin, atan2, floor, sinh, cosh, asinh, log
import numpy as np
from scipy.integrate import solve_ivp

def flow(fun,start,end,state,step=.08):
    sol = solve_ivp(fun,(start,end),state,method="DOP853",
                    rtol=2e-11,atol=2e-13,max_step=step)
    assert sol.success
    return sol.y[:,-1]

def direct(b,a,d,w,e,locked=False):
    # tau=e*sinh(s), integrate the original phase or two linear columns
    edge = asinh(pi/e)
    gap = e*e/(1+sqrt(1-e*e))
    def rhs(s,z):
        t = e*sinh(s)
        dt = e*cosh(s)
        k = dt/(w*(gap+2*(1-gap)*sin(t/2)**2))
        f = k*(b+a*sin(t))+d*dt
        if locked:
            return [f+k*cos(u) for u in z]
        p,q = (k-f)/2,(k+f)/2
        x,y,u,v,angle = z
        return [p*y,q*x,p*v,q*u,q*cos(angle)**2-p*sin(angle)**2]
    if locked:
        def period(v):
            return flow(rhs,-edge,0,flow(rhs,0,edge,v))
        center = period([0.])[0] % (2*pi)
        starts = np.array([center-e*.2,center+e*.2])
        dif = (period(starts)-starts)/(2*pi)
        n = round(np.mean(dif))
        assert min(dif)+1e-6 < n < max(dif)-1e-6, dif
        return n
    x,y,u,v,ang = flow(rhs,-edge,edge,[1,0,0,1,0])
    half = (x+v)/2
    # The displacement of the first column selects an interval of length one.
    m = floor(ang/pi)
    assert abs(x*v-y*u-1)<1e-4
    return m+np.arccos(np.clip((-1)**m*half,-1,1))/pi,half

def rotating(b,a,d,w):
    k = sqrt(b*b-1)
    def rhs(t,z):
        ph = k*t/w+b/k*(a/w*log(1+t*t)*(-1)+2*d*np.arctan(t))
        g = (-2*a*t/w+2*d)/(1+t*t)
        p,q = -g*sin(ph)/(2*k),-g*cos(ph)/(2*k)
        x,y,u,v,f = z
        return [p*x+q*y,q*x-p*y,p*u+q*v,q*u-p*v,
                q*cos(2*f)-p*sin(2*f)]
    x,y,u,v,f = flow(rhs,-1200,1200,[1,0,0,1,0],.35)
    phi = atan2(y-u,x+v)
    phi += 2*pi*round((f-phi)/(2*pi))
    return b*d/k+phi/pi, np.hypot(x+v,y-u)/2

def wave(d,w,e):
    energy = d/w-.25
    mu = sqrt(abs(energy))
    def free(t):
        if mu == 0:
            return np.array([[1.,-t],[0.,1.]])
        if energy < 0:
            return np.array([[cosh(mu*t),-sinh(mu*t)/mu],[-mu*sinh(mu*t),cosh(mu*t)]])
        return np.array([[cos(mu*t),-sin(mu*t)/mu],[mu*sin(mu*t),cos(mu*t)]])
    def scatter(v):
        def rhs(t,z):
            x,y,u,r = z
            p = energy+v/cosh(t)**2
            return [-y,p*x,-r,p*u]
        cut = 16.
        m = flow(rhs,-cut,cut,[1,0,0,1]).reshape(2,2).T
        return free(-cut)@m@free(-cut)
    r = free(log(8/e))
    return np.trace(scatter(.75)@r@scatter(d*d-.25)@r)/2

def core(cut):
    def rhs(v,z):
        return [cos(z[0])**2 + v*sin(z[0])**2]
    phase = flow(rhs,-cut,cut,[pi/2],.025)[0]
    angle = atan2(sqrt(cut)*sin(phase),cos(phase))
    return angle+2*pi*round((phase-angle)/(2*pi))-2*cut**1.5/3

def threshold(a,d,gamma):
    # Compare the positive-side wave and the backward negative separatrix in the balanced frame.
    t = 0.0002
    def rhs(u,z):
        return [(2*cos(z[0]/2)**2+a*sin(u))/(2*sin(u/2)**2)+d]
    neg = flow(rhs,-2*np.arctan(t),-pi,[pi],.005)[0]
    pos = flow(rhs,pi,2*np.arctan(t),[neg],.005)[0]
    angle = atan2(sqrt(a*t)*sin(pos/2),cos(pos/2))
    angle += 2*pi*round((pos/2-angle)/(2*pi))
    return (gamma-2*sqrt(a/t)-angle)/pi
