"""Check of the pair estimate in the proof (exact, integers and fractions).  For D>=3 and 2<=a<=b:
F = (a+b-2)/D + D/(ab) + (a+b-2)/(ab);   if F<1:  a+b>=22, D>=21, and E = (1-F)/3 * ab/(a+b-1) <= D/48.     usage: region.py DMAX"""
import sys
from fractions import Fraction as X
n=low=0;bad=[0,0,0];ctl=0;hi=(0,)
for D in range(3,int(sys.argv[1])+1):
    for a in range(2,D+2):
        for b in range(a,D+3-a):                       # F<1 needs a+b-2<D
            n+=1;t=(a+b-2)*(a*b+D)+D*D                 # F = t/(D a b)
            if t<D*a*b:
                low+=1;num=D*a*b-t;den=3*D*(a+b-1);bad[0]+=a+b<22;bad[1]+=D<21;bad[2]+=48*num>D*den;ctl+=80*num>D*den;hi=max(hi,(num/den/D,D,a,b))
print('triples with a+b-2<D:',n,' with F<1:',low,' failures (a+b>=22, D>=21, E<=D/48):',bad,' control E<=D/80 fails:',ctl,' largest E/D:',hi)
sys.exit(3 if any(bad) or not ctl else 0)
