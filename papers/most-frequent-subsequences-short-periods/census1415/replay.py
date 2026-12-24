# Check again with the saved coefficients (no LP, standard library only) and check completeness. Usage: replay.py p
import sys,json; import os; H=os.path.dirname(os.path.abspath(__file__)); sys.path.insert(0,os.path.join(H,'..','census')); from check_455 import check,canonical
assert 'numpy' not in sys.modules
p=int(sys.argv[1]); C={c['w']:c for c in json.load(open(os.path.join(H,'s%d.json'%p)))['ok']}; R=json.load(open(os.path.join(H,'e%d.json'%p))); n=0
for w,r in R.items(): x=check(C[w],witness=r['comb']); assert x['theta_num']==r['theta']; n+=1
assert 'numpy' not in sys.modules and 'scipy' not in sys.modules
have={canonical(w) for w in R}; allc=set()
for m in range(1<<(p-1)):              # by exchange of letters it is enough to take the words that begin with 0
    w=format(m,'0%db'%p)
    if any(p%d==0 and w==w[:d]*(p//d) for d in range(1,p)): continue
    allc.add(canonical(w))
print('p=%d: certificates accepted %d, classes in total %d, classes without certificate %s'%(p,n,len(allc),sorted(allc-have)))
c=C[next(iter(R))]; b=[list(x) for x in R[c['w']]['comb']]; b[0][2]=[0]*len(b[0][2])
for name,fn in (('coefficients set to 0',lambda:check(c,witness=b)),('x shifted by 0.1%',lambda:check(dict(c,x=c['x']*1.001),witness=R[c['w']]['comb']))):
    try: fn(); print('control',name,'-> accepted')
    except AssertionError as e: print('control',name,'-> rejected',e)
