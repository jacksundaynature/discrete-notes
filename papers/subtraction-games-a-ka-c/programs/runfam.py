import sys,json
from family import *
def build(k,j,band,asamp,qs):
    """band=(l1,m1,l2,m2); makes the template from the samples (a,s)"""
    l1,m1,l2,m2=map(Fr,band)
    samples={};info={}
    for a in asamp:
        lo=math.ceil(l1*a+m1); hi=math.floor(l2*a+m2)
        for s in sorted({lo,hi,(lo+hi)//2}):
            if s<lo or s>hi: continue
            h=(k+1)*a; b=k*a; D={};LP=[]
            for q in qs:
                c=h*q+j*a+s; l,p=exact(a,b,c); LP.append((l,p))
                const = p<=h
                PV=h*(q+1) if const else p
                if PV<c: PV=h*(q+2)
                X=gseq(a,b,c,l+2*PV)
                D[q]=(segs_of(X[:l],h),segs_of(X[l:l+PV],h),const,l,p)
            samples[(a,s)]=D
    return samples
if __name__=='__main__':
    k,j=int(sys.argv[1]),int(sys.argv[2]); band=tuple(map(Fr,sys.argv[3].split(',')))
    asamp=list(map(int,sys.argv[4].split(','))); qs=list(map(int,sys.argv[5].split(',')))
    S=build(k,j,band,asamp,qs)
    for part,name in ((0,'U'),(1,'V')):
        T,err=infer({key:{q:S[key][q][part] for q in qs} for key in S},qs)
        print(name,err if err else '')
        if T:
            for sg in T: print('  ',sg[0],' '.join(f"{l}^{F}" for l,F in sg[1]),sg[2] if sg[0]=='P' else '')
