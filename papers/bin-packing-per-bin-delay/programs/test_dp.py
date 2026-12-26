import random, sys, json
from bp import *
seed=int(sys.argv[1]); ninst=int(sys.argv[2]); nmax=int(sys.argv[3]); U=int(sys.argv[4]); tmax=int(sys.argv[5]); ts=[int(x) for x in sys.argv[6].split(',')]
ctrl=sys.argv[7] if len(sys.argv)>7 else 'none'
random.seed(seed); set_unit(U)
st={'inst':0,'max_ratio':{}, 'viol':{}, 'F_lt_opt':0}
for t in ts: st['max_ratio'][t]=0.0; st['viol'][t]=0
for _ in range(ninst):
    n=random.randint(3,nmax)
    items=[(random.choice([2,3,4,5,6,7,8,9,10,11]) if random.random()<.8 else random.randint(1,12), random.randint(0,tmax)) for _ in range(n)]
    opt,_p=opt_bruteforce(items); st['inst']+=1
    for t in ts:
        kw={}
        if ctrl=='nf': kw=dict(use_round=False)
        if ctrl=='round_late': kw=dict(rule='late')
        F=dp_cost(items,t,n,**kw)
        if F is None: st['viol'][t]+=1; continue
        if F<opt: st['F_lt_opt']+=1   # would mean an invalid packing
        r=F/opt; st['max_ratio'][t]=max(st['max_ratio'][t],r)
        if 2*F*t > 3*(t+U)*opt: st['viol'][t]+=1   # F <= 1.5(1+1/t_real) OPT with t_real=t/U
print(json.dumps(st))
