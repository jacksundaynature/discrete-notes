# Controls: damaged input must be rejected; the transfer formula is compared with direct counting
import json,copy,itertools,os,sys
from fractions import Fraction as F
import verify16 as v, verify16b as b
H=os.path.dirname(os.path.abspath(__file__)); C=json.load(open(H+'/cert16.json')); B=json.load(open(H+'/cert16b.json')); q=lambda *a:None
def bad(n,g,only=(0,)):
    D=copy.deepcopy(C); g(D['classes'][only[0]])
    try: v.main(D,q,only); print('control',n,'-> accepted')
    except AssertionError as e: print('control',n,'-> rejected',str(e)[:60])
S=lambda c:c['dirs'][0]['start']
bad('unchanged (should be accepted)',lambda c:None)
bad('t shifted by 2^-460',lambda c:c.__setitem__('T',str(int(c['T'])+2**40)))
bad('one combination reduced by 1%',lambda c:S(c)['comb'][0].__setitem__(2,[[j,int(.99*x)] for j,x in S(c)['comb'][0][2]]))
bad('one edge deleted',lambda c:S(c)['comb'].pop())
bad('scale g 1% larger',lambda c:c['dirs'][0].__setitem__('g',int(1.01*c['dirs'][0]['g'])))
bad('start word replaced by the empty word',lambda c:c['dirs'][0]['shifts'][0].__setitem__('ua',''))
bad('cyclic shift k replaced by k+1',lambda c:c['dirs'][0]['shifts'][0].__setitem__('k',9))
bad('second eigenvector replaced by the third unit vector',lambda c:[m.__setitem__(0,[2**420*(i==2) for i in range(16)]) for m in c['modes'][c['dirs'][0]['i']]])
def badb(n,g):
    D=copy.deepcopy(B); g(D[0])
    try: b.main(D,C,q,(0,)); print('control b',n,'-> accepted')
    except AssertionError as e: print('control b',n,'-> rejected',str(e)[:60])
badb('unchanged (should be accepted)',lambda c:None)
badb('one combination reduced by 1%',lambda c:c['certs'][2]['comb'][0].__setitem__(2,[[j,int(.99*x)] for j,x in c['certs'][2]['comb'][0][2]]))
badb('words for the lower bounds emptied',lambda c:c.__setitem__('words',[['','','','']]*16))
badb('two certificates removed',lambda c:c.__setitem__('certs',c['certs'][:1]+c['certs'][3:]))
# sum_m occ(u,w^m) t^m = b_k A_u e_k/(1-t) for the shifted word with the matrices of the unshifted one, as power series up to t^3
def occ(u,W):
    c=[1]+[0]*len(u)
    for a in W:
        for i in range(len(u),0,-1):
            if u[i-1]==a: c[i]+=c[i-1]
    return c[-1]
n=0; N=4; mul=lambda x,y:[sum(x[i]*y[m-i] for i in range(m+1)) for m in range(N)]
for w,k in (('0000010011011111',8),('0001100011011011',5)):
    p=16; sh=w[k:]+w[:k]; g=[1]*N; tg=[0]+[1]*(N-1)
    for L in range(5):
        for u in itertools.product('01',repeat=L):
            z=[[int(r==(k-1)%p)]+[0]*(N-1) for r in range(p)]
            for a in u: z=[[sum(x) for x in zip(*[mul(tg if r<=s else g,z[s]) for s in range(p)])] if w[r]==a else [0]*N for r in range(p)]
            tot=[0]*N
            for r in range(p): tot=[x+y for x,y in zip(tot,mul([0,1]+[0]*(N-2) if (k and r+1>k) else [1]+[0]*(N-1),z[r]))]
            tot=mul(tot,g); assert tot==[occ(u,sh*m) for m in range(N)],(w,k,u,tot,[occ(u,sh*m) for m in range(N)]); n+=N
print('transfer formula with shifted ends = direct counting in',n,'cases')
