"""Independent numerical experiment, using the rectified ODE throughout."""

def field(x, drive):
    a, b, c = x
    return (max(0., drive - 1.2*b - .8*c) - a,
            max(0., drive - 1.5*a - .6*c) - b,
            max(0., drive - a/3 - 1.5*b) - c)

def add(x, v, h):
    return tuple(z+h*d for z,d in zip(x,v))

def evolve(x, span, steps, start, end):
    dt = span / steps
    for i in range(steps):
        def bias(j):
            z = (i+j)/steps
            return start + (end-start)*z*z*(3-2*z)
        a = field(x,bias(0))
        b = field(add(x,a,dt/2),bias(.5))
        c = field(add(x,b,dt/2),bias(.5))
        d = field(add(x,c,dt),bias(1))
        x = add(x,[v+2*w+2*y+z for v,w,y,z in zip(a,b,c,d)],dt/6)
    return x

def distance(x,y):
    return max(abs(a-b) for a,b in zip(x,y))

states = {'S':(0.,1.,0.), 'F':(3/11,5/11,5/22)}
for state in states.values():
    assert max(map(abs,field(state,1))) < 1.e-14
for ratio,targets in [(2,'SF'),(5,'FS'),(6,'FS'),(8,'FS'),(32,'SS'),(64,'SS')]:
    for dt in (.02,.01):
        for duration in (0.,1.e-6):
            for name,target in zip(('S','F'),targets):
                x = tuple(z/ratio for z in states[name])
                if duration:
                    x = evolve(x,duration,16,1/ratio,1.)
                x = evolve(x,80.,round(80/dt),1.,1.)
                # A large separation at time 80 is a diagnostic only.
                if distance(x,states[target]) >= .14:
                    raise ValueError((ratio,name,x,target))
                other = 'S' if target=='F' else 'F'
                if distance(x,states[other]) <= .4:
                    raise ValueError('wrong destination accepted')
    print('ratio',ratio,'from S,F:',*targets,'both step sizes and rise times passed')
for name in states:
    x = evolve(states[name],3000.,150000,1.,5.)
    x = evolve(tuple(z/5 for z in x),80.,4000,1.,1.)
    if distance(x,states[name])>.01:
        raise ValueError('slow control failed')
    print('slow rise by 5 from',name,'retains',name)
