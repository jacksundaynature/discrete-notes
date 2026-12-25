#!/usr/bin/env python3
"""Reads the records and checks that they prove that there is no configuration with 39 leaves and 4 orders:  all triples of sizes (at most 16) occur; a triple
is done by one verified formula ('plain'), or by the verified cover formula and one verified formula for each class of cases, where a class is a set of cases closed under
reversal and exchange of classes of equal sizes (computed here again, with other code) and the forbidden classes were verified in EARLIER lines; or, for the
classes left over, by the verified formulas for all multisets of 4 of them (data/last.txt).
usage: check_records.py DATA            |  check_records.py DATA --rehash PART OF     also makes every verified formula again and compares its SHA-256"""
import sys,re,itertools,subprocess,os,hashlib
D=sys.argv[1]; N=39; R=(16,19,20,23); P=os.path.dirname(os.path.abspath(__file__))
rows=[]
for name in ('n39_plain','n39_cover','n39_16_12_11','n39_15_13_11','n39_15_12_12','last'):
    for l in open(f'{D}/{name}.txt'):
        m=re.match(r'\((\d+), (\d+), (\d+)\) (case|types) (.*?) ?(?:forbidden (\[.*?\]) )?solver (.*?) checker (\S+)',l)
        if m: rows.append(dict(size=tuple(map(int,m.group(1,2,3))),kind=m[4],what=m[5].strip(),forb=eval(m[6] or '[]'),ok=m[7]=='UNSAT' and m[8]=='VERIFIED',sha=l.split()[-1],file=name))
def allowed(v,size,t):
    for z in range(3):
        inz,outz=v[z],t-v[z]; inz2,outz2=size[z]-v[z],N-t-size[z]+v[z]
        if min(inz,outz2)>8 or min(inz2,outz)>8: return False
    return True
def types(size):
    out=[()]
    for i,t in enumerate(R):
        new=[]
        for w in out:
            lo=w[-1] if w else (0,0,0)
            for x in range(lo[0],size[0]+1):
                for y in range(lo[1],size[1]+1):
                    z=t-x-y
                    if lo[2]<=z<=size[2] and allowed((x,y,z),size,t): new.append(w+((x,y,z),))
        out=new
    return sorted(out)
def orbit(w,size):
    S={w}
    while True:
        T=set(S)
        for u in S:
            T.add(tuple(tuple(size[z]-u[3-i][z] for z in range(3)) for i in range(4)))
            for a,b in ((0,1),(1,2),(0,2)):
                if size[a]==size[b]:
                    p=[0,1,2]; p[a],p[b]=b,a; T.add(tuple(tuple(v[p[z]] for z in range(3)) for v in u))
        if T==S: return S
        S=T
good=True
for size in [(a,b,N-a-b) for a in range(16,0,-1) for b in range(a,0,-1) if 1<=N-a-b<=b]:
    r=[x for x in rows if x['size']==size and x['ok']]
    if any(x['what']=='plain' for x in r): print(size,'one formula'); continue
    L=types(size); num={w:i for i,w in enumerate(L)}; orb={i:frozenset(num[x] for x in orbit(w,size)) for i,w in enumerate(L)}; seen=set(); order=True; right=True
    for x in r:
        if x['kind']!='case' or x['what']=='cover': continue
        j,w=x['what'].split(' ',1); j=int(j); right&=L[j]==eval(w); order&=set(x['forb'])<=seen; seen.add(j)
    done=set().union(*[orb[j] for j in seen]) if seen else set(); left=sorted({min(orb[i]) for i in range(len(L)) if i not in done})
    cover=any(x['what']=='cover' for x in r); fin=True
    if left: M={eval(x['what']) for x in r if x['kind']=='types'}; fin=all(t in M for t in itertools.combinations_with_replacement(left,4))
    ok=cover and order and right and fin; good&=ok
    print(size,'types',len(L),'classes',len(set(orb.values())),'verified',len({min(orb[j]) for j in seen}),'left',left,'multisets of these verified',fin if left else '-','cover',cover,'forbidden only after verification',order,'->',ok)
print('no configuration with 39 leaves:',good)
if len(sys.argv)>2:
    part,of=int(sys.argv[3]),int(sys.argv[4]); W=os.environ['WORK']; base=None; bad=cnt=0; todo=[x for x in rows if x['ok']]
    for i,x in enumerate(todo):
        if i%of!=part: continue
        a=list(map(str,x['size'])); cu=('16,19,20,23','16,23','16,23') if x['file']!='n39_plain' else ('16,20,23','16,20,23','0') if x['size'] in((16,16,7),(16,14,9),(15,14,10)) else ('16,20,23','16,23','16,23')
        key=(x['size'],cu,x['kind']); f=f'{W}/re{part}.cnf'; g=f+'.x'; env=dict(os.environ,RANKS='16,19,20,23',DUMP=g,DONE=','.join(map(str,x['forb'])))
        if x['kind']=='types': env['FREE']='1'
        if key!=base: subprocess.run([sys.executable,P+'/halfsat.py','4',*a,*cu,f],env=env,check=True,capture_output=True); base=key
        if x['kind']=='types': t=eval(x['what']); cmd=['alltypes.py','4',*a,'16,19,20,23',f,'1','x','x','9,14',str(list(itertools.combinations_with_replacement((9,14),4)).index(t))]
        else: cmd=['cases.py','4',*a,'16,19,20,23',f,'1','x','x',x['what'].split()[0]]
        subprocess.run([sys.executable,P+'/'+cmd[0],*cmd[1:]],env=env,check=True); h=hashlib.sha256(open(g,'rb').read()).hexdigest(); cnt+=1; bad+=h!=x['sha']
        if h!=x['sha']: print('DIFFERENT',x)
    print('formulas made again',cnt,'different',bad); good&=bad==0
sys.exit(not good)
