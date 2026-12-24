"""Lemma 3 and Corollary 2, numerically."""
import sys
sys.path.insert(0,'programs')
from build import least
from pred import pred
c=b=z=y=0
for d in range(3,15):
    for n in range(2*d+1,2*d*d+20):
        if n*d%2:continue
        if 2*n>d*(d+2):c+=1;b+=pred('ID',d,n)!=-(-2*n//(d+2))
        if 2*n>(d-1)*(d+3):c+=1;b+=pred('LD',d,n)!=-(-2*n//(d+3))
for D in range(3,30):
    for n in range(2*D+1,2*D+80):
        if n*D%2:continue
        for k in('ID','LD'):
            for dense in(False,True):
                if dense and n<2*D+2:continue
                s=least(k,D,n,dense)[0];z+=1
                a=k=='ID' and D==3 and n==8 and not dense;be=k=='ID' and D==3 and dense
                y+=not(s==4 if a else s==n//2 if be else s<=(n-1)//2)
print('corollary 2: cases',c,'different',b);print('lemma 3: cases',z,'violations',y)
