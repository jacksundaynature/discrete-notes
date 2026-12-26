# closed forms for period and saltus, read from the certificates at every covered point with x<=400; and full coverage of x<=60
import json,sys
from sweep import inside
R=[json.loads(l) for l in open(sys.argv[1])];ev=lambda f,x,d:f[0]*x+f[1]*d+f[2]
def look(x,d):
    o={(ev(r['p'],x,d),r['s']) for r in R if inside([tuple(q) for q in r['rays']],x,d)}
    return o
n=bad=multi=0;sal={}
for x in range(4,401,2):
    for d in range(1,x,2):
        if 9*d>=8*x and x>60: break
        o=look(x,d)
        if len(o)!=1: multi+=1;print('coverage/uniqueness',x,d,o);continue
        (p,s),=o
        if d==1: f=(6*x,8)
        elif 2*d<=x+2: f=(10*x,16)
        elif 3*d<=2*x+1: f=(36*x-4*d+6,64)
        elif 4*d<=3*x+4: f=(18*x,32)
        else: sal[s]=sal.get(s,0)+1;continue
        n+=1
        if f!=(p,s): bad+=1;print('formula',x,d,p,s,f)
print('points',n,'bad',bad,'not exactly one (p,s)',multi,'saltus counts outside the closed-form range',sal)
sys.exit(bad>0 or multi>0)
