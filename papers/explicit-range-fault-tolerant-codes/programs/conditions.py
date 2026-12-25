"""The numerical conditions of Sections 4 and 6, for twelve consecutive degrees and many s; the hand inequalities; Simpson's conditions for small order and defect."""
import sys
from setup import *
def cond(main):
    bad=0
    for k in PAR:
        m,D0,r0,d0,C=(MAIN if main else ALT)[k];p,q0=PAR[k];cases=big=0;worst=9e9;rs=set();far=xs=0
        for d in range(d0,d0+12):
            t,D=order(k,d,main);top=D+3*t if main else D+3*t-1;q=q0(d)
            bad+=t<2*D-1 or not main and (t-2*D+1)%4!=0
            for s0 in [*range(2*d+C,2*d+C+m+5,1 if m<200 else 5),5*d,9*d]:
                for n in {q*s0//p-(q*s0//p)*d%2,(q*(s0-1)//p+1)+(q*(s0-1)//p+1)*d%2}:
                    s,delta=F(k,d,n)
                    if s<2*d+C:continue
                    H,P,forb,g=detectors(k,d,s,delta);r=[x-3*t for x in g];size=blocks(k,s,m);R=max(r);f=max(map(len,forb))
                    far=max(far,max(min((u-v)%s,(v-u)%s) for u in range(s) for v in forb[u]))
                    X=sum(r)-3*(n-s-len(P)-t*s);o=cap=0;xs=max(xs,X-d)
                    for i,z in enumerate(size):
                        y=sum(r[o:o+z]);o+=z;x=y%3;cap+=x+3*((y//4-x)//3);worst=min(worst,y-6*R*(3*R+1+FORB[k]));bad+=i>0 and x>0 or y<4*R
                        if i==0:first=x
                    bad+=2*top>=s or max(size)>D0 or worst<=0 or not first<=X<=cap or (X-first)%3!=0 or min(r)<1 or f>FORB[k] or X>d+3
                    cases+=1;big=max(big,max(size));rs.add(R)
        print('main' if main else 'alternative',k,'d',d0,'-',d0+11,'cases',cases,'largest residual degrees',sorted(rs),'longest block',big,'bound',D0,'| forbidden pairs: distance <=',far,'| X-d <=',xs,'| least margin in (3):',worst,flush=True)
    return bad
def hand():
    bad=0
    for top,m1,m2,m3,tail in((5,123,84,42,6),(8,177,96,48,9)):
        a=[m1*r-5-6*r*(3*r+5) for r in range(3,top+1)];b=[m2*(3*r+2)-6*(r+2)*(3*r+14) for r in range(4,tail+1)];c=[m3*(5*r+3)-3-6*(r+1)*(3*r+11) for r in range(4,tail+1)]
        print('margins of the hand inequalities: LD',a,'DET:IC',b,'ERR:IC',c);bad+=min(a+b+c)<=0
    return bad
def lang(D,t,hook):
    n=2*t+hook;full=((1<<n)-1)&~(1<<(2*t-1) if hook else 0);res=[]
    def go(used,j):
        if j<D:return True
        for a in range(n-j):
            m=1<<a|1<<(a+j)
            if m&~full or used&m:continue
            res.append((a+1,a+1+j))
            if go(used|m,j-1):return True
            res.pop()
        return False
    return res if go(0,D+t-1) else None
def simpson():
    bad=c=par=0
    for D in range(2,6):
        for t in range(1,2*D+5):
            for hook in(0,1):
                w=(t>=2*D-1 and t%4 in((0,1) if D%2 else (0,3))) if not hook else (t*(t-2*D+1)+2>=0 and t%4 in((2,3) if D%2 else (1,2)))
                if (t*(2*t+1)+hook+sum(range(D,D+t)))%2:par+=1;bad+=w;continue          # impossible by parity
                r=lang(D,t,hook);c+=1;bad+=bool(r)!=w
                if r:
                    T=[(b-a,a+D+t-1,b+D+t-1) for a,b in r]
                    bad+=sorted(sum(T,()))!=[y for y in range(D,D+3*t+hook) if not(hook and y==D+3*t-1)] or any(p+q!=z for p,q,z in T)
    print('Langford sequences, 2<=D<=5, t<=2D+4:',c,'complete searches,',par,'cases excluded by parity; disagreements with the conditions',bad);return bad
bad=hand()+simpson()+cond(True)+cond(False);print('conditions: failures',bad);sys.exit(bool(bad))
