# max over 3-sets versus {0^k, 0^{k-1}1, 10^{k-1}}
from check import *
diff=0
for q,ks in ((2,(2,3,4,5,6)),(3,(2,3)),(4,(2,))):
    for k in ks:
        W=words(q,k);C=[[cor(u,v,q) for v in W] for u in W];best=F(0);n=0
        for S in itertools.combinations(range(len(W)),3):
            (a,b,c),(d,e,f),(g,h,i)=[[C[x][y] for y in S] for x in S]
            co=(e*i-f*h)-(d*i-f*g)+(d*h-e*g)-(b*i-c*h)+(a*i-c*g)-(a*h-b*g)+(b*f-c*e)-(a*f-c*d)+(a*e-b*d)
            det=a*(e*i-f*h)-b*(d*i-f*g)+c*(d*h-e*g); v=F(det,co)
            if v>best: best=v;n=1
            elif v==best: n+=1
        z=(0,)*k; e,_=Ecor([z,z[1:]+(1,),(1,)+z[1:]],q); diff+= e!=best; print(q,k,'max',best,'count',n,'candidate',e,'OK' if e==best else 'DIFF',flush=True)
sys.exit(diff>0)
