"""damaged copies of cert.json must be rejected by check_cert.py; exit 0 only if all are, and the original is accepted"""
import json,copy,io,contextlib,tempfile,os,sys
import check_cert as cc
C=json.load(open('../data/cert.json'))
def run(X):
    with tempfile.NamedTemporaryFile('w',suffix='.json',delete=False) as f:json.dump(X,f)
    o=io.StringIO()
    with contextlib.redirect_stdout(o):r=cc.main(f.name)
    os.unlink(f.name);return r,next((l for l in o.getvalue().split('\n') if 'FAILED' in l or 'NOT' in l),'accepted')
ok=run(C)[0]==0;print('original accepted:',ok)
ix=lambda R,e,c:next(i for i,x in enumerate(C) if (x['R'],x['e'],x['c'])==(R,e,c))
def d1(X):X[ix(13,4,1)]['pattern'].pop()
def d2(X):X[ix(13,4,1)]['pattern'][0][2]+=1
def d3(X):X[ix(8,4,0)]['gadgets'][1]['triples'].pop()
def d4(X):X[ix(6,1,0)]['gadgets'][0]['fours'].pop()
def d5(X):X[ix(11,3,1)]['gadgets'][1]['fours'][0][0]+=1
def d6(X):X[ix(9,3,0)]['gadgets'][0]['e']=2;X[ix(9,3,0)]['e']=2
def d7(X):del X[ix(7,4,1)]
def d8(X):t=X[ix(7,3,0)]['gadgets'][0]['triples'];t[0],t[1]=[t[0][0],t[0][1],t[1][2]],[t[1][0],t[1][1],t[0][2]]
def d9(X):X[ix(6,0,0)]['R']=9
for n,f in (('pattern triple removed',d1),('pattern triple moved',d2),('patch triple removed',d3),('4-set removed',d4),('4-set moved',d5),('wrong e',d6),('cell missing',d7),('two triples exchange an element (degrees unchanged)',d8),('wrong R',d9)):
    X=copy.deepcopy(C);f(X);r,l=run(X);ok&=r!=0;print(f'{n}: {"rejected" if r else "ACCEPTED"} | {l}')
print('ALL CONTROLS OK' if ok else 'CONTROL FAILED');sys.exit(0 if ok else 1)
