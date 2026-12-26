import sys,random,collections
sys.path.insert(0,sys.argv[0].rsplit('/',1)[0])
import construct as c
hit=collections.Counter()
src=open(c.__file__).read().split('\n')
codes={c.Fpath.__code__,c.Tcycle.__code__,c.glue.__code__,c.theta.__code__,c.cyl.__code__}
lines=set()
def tr(fr,ev,arg):
    if fr.f_code in codes:
        if ev=='line': lines.add((fr.f_code.co_name,fr.f_lineno))
        return tr
    return None
sys.settrace(tr)
# all small networks (coverage), then random larger ones
L=c.terms(int(sys.argv[3]))
for m in L:
    for t in L[m]: c.run(t)
    print('small done',m,flush=True)
random.seed(int(sys.argv[1]));done=0;big=0;edges=0;skip=0
import time;T=time.time()
while time.time()-T<float(sys.argv[2]):
    m=random.randint(10,20); t=c.rand(m)
    n=c.build(t)
    if not c.simple() or c.count_trees(n.E)>1500: skip+=1; continue
    code=c.Tcycle(n); c.verify(n.E,code); r=len(code); done+=1; big=max(big,r); edges=max(edges,m)
sys.settrace(None)
print('random verified',done,'max edges',edges,'max trees',big,'skipped',skip)
import dis
for f in (c.Fpath,c.Tcycle,c.glue,c.theta,c.cyl):
    want={l for _,l in dis.findlinestarts(f.__code__)}-{f.__code__.co_firstlineno}
    miss=sorted(want-{l for n,l in lines if n==f.__name__})
    print(f.__name__,'lines never run:',[(l,src[l-1].strip()[:60]) for l in miss])
# controls: the verifier must reject damaged codes
t=('P',('S','e','e'),('S','e','e'),('S','e','e','e'),'e'); n=c.build(t); code=c.Tcycle(n)
def bad(x,name):
    try: c.verify(n.E,x); print('CONTROL PASSED (wrong):',name)
    except AssertionError as ex: print('control rejected:',name,ex)
c.verify(n.E,code); print('intact code accepted,',len(code),'trees')
bad(code[:-1],'one tree missing')
k=code[:]; k[1],k[7]=k[7],k[1]; bad(k,'two trees swapped')
bad(code[:-1]+code[:1],'repeated tree')
