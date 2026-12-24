"""standalone check of data/periodic_codes.json (upper bounds) from the definition; every single deletion of a detector is a control.
lattice (a,b,c): periods (a,0),(b,c); detector number q*(x+a*y)+type."""
import json
from fractions import Fraction
def nb(G,v):
    x,y,c=v
    if G=='HEX':return {v,(x,y,1-c)}|({(x-1,y,1),(x,y-1,1)} if c==0 else {(x+1,y,0),(x,y+1,0)})
    S={'SQR':[(1,0),(0,1)],'TRI':[(1,0),(0,1),(1,-1)],'KNG':[(1,0),(0,1),(1,-1),(1,1)]}[G];return {v}|{(x+s*a,y+s*b,c) for a,b in S for s in (1,-1)}
import sys
bad=0
for C in json.load(open('../data/periodic_codes.json')):
    G=C['grid'];a,b,c=C['lattice'];q=2 if G=='HEX' else 1
    def ok(D):
        det=lambda v:q*((v[0]-(v[1]//c)*b)%a+a*(v[1]%c))+v[2] in D
        for y in range(c):
            for x in range(a):
                for t in range(q):
                    u=(x,y,t);N=nb(G,u)
                    if sum(map(det,N))<2:return False
                    for v in {w for m in N for w in nb(G,m)}-{u}:
                        M=nb(G,v)
                        if sum(map(det,N-M))<2 and sum(map(det,M-N))<2:return False
        return True
    D=set(C['detectors']);d=Fraction(len(D),a*c*q);r=(d==Fraction(C['density']),ok(D),sum(ok(D-{z}) for z in D));bad+=r!=(True,True,0);print(G,'lattice',(a,b,c),'detectors',len(D),'of',a*c*q,'density',d,'claimed',C['density'],r[0],'DET:IC',r[1],'still valid after one deletion:',r[2])
sys.exit(bad>0)
