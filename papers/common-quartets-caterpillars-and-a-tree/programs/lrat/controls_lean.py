#!/usr/bin/env python3
"""Controls for lratmain: changed proofs and formulas.   usage: controls_lean.py LRATMAIN FORMULA.cnf PROOF.bin WORK      (used with the formula and the proof 20)
Prints for each change the answer of lratmain.  Removing hints to clauses with one literal does no harm: the checker keeps the values from all such clauses."""
import sys,random,subprocess,os
K,f,p,W=sys.argv[1:]; os.makedirs(W,exist_ok=True); b=open(p,'rb').read(); T=open(f).read().split('\n'); M=int(T[0].split()[3]); random.seed(1)
def num(i):
    x=s=0
    while True:
        c=b[i]; i+=1; x|=(c&127)<<s; s+=7
        if c<128: return x,i
S=[];i=0                                                                     # steps: (kind, [literals or numbers, hints]), numbers as in the file
while i<len(b):
    k=b[i:i+1]; i+=1; parts=[]
    for _ in range(2 if k==b'a' else 1):
        L=[]
        while b[i]: x,i=num(i); L.append(x)
        i+=1; parts.append(L)
    S.append((k,parts))
def enc(x):
    r=bytearray()
    while x>127: r.append(x&127|128); x>>=7
    r.append(x); return bytes(r)
ser=lambda S: b''.join(k+b''.join(b''.join(map(enc,L))+b'\0' for L in P) for k,P in S)
assert ser(S)==b
A=[i for i,(k,P) in enumerate(S) if k==b'a']; size={P[0][0]//2:len(P[0])-1 for k,P in S if k==b'a'}
length=lambda h: size[h//2] if h//2>M else len(T[h//2].split())-1
def ask(what,proof=None,text=None):
    g,q=f,p
    if proof is not None: q=W+'/c.bin'; open(q,'wb').write(ser(proof))
    if text is not None: g=W+'/c.cnf'; open(g,'w').write('\n'.join(text))
    o=subprocess.run([K,g,q],capture_output=True,text=True); s=o.stdout
    print(what+':','other text' if 'the file: false' in s else 'accepted' if o.returncode==0 and '\nUNSAT (verified)\n' in s else 'rejected' if 'NOT VERIFIED' in s else 'error '+o.stderr.strip(),flush=True)
def hints(i,H): return S[:i]+[(b'a',[S[i][1][0],H])]+S[i+1:]
ask('unchanged')
for i in sorted(random.sample([i for i in A[:-1] if any(length(h)>1 for h in S[i][1][1])],4)):
    H=S[i][1][1]; j=random.choice([j for j,h in enumerate(H) if length(h)>1]); ask(f'step {A.index(i)+1} of {len(A)}, hint {j+1} of {len(H)} removed, a clause with {length(H[j])} literals',hints(i,H[:j]+H[j+1:]))
i=A[-1]; H=S[i][1][1]; one=[j for j,h in enumerate(H) if length(h)==1]; more=[j for j in range(len(H)) if j not in one]
ask(f'last step, all {len(one)} hints to clauses with one literal removed',hints(i,[H[j] for j in more]))
ask(f'last step, all {len(more)} other hints removed',hints(i,[H[j] for j in one]))
ask('without the step of the empty clause',S[:i]); i=A[len(A)//2]; ask('without one step in the middle',S[:i]+S[i+1:])
used=sorted({h//2 for i in A for h in S[i][1][1] if h//2<=M})
for h in random.sample(used,3):
    l=T[h].split(); l[0]=l[0][1:] if l[0][0]=='-' else '-'+l[0]; ask(f'sign of a literal changed in clause {h}, which the proof uses',text=T[:h]+[' '.join(l)]+T[h+1:])
h=used[0]; ask(f'clause {h}, which the proof uses, replaced by a copy of another clause',text=T[:h]+[T[h+1 if h<M else h-1]]+T[h+1:])
ask('the same formula with 0 written before a number',text=T[:5]+[T[5].replace('-','-0',1) if T[5][0]=='-' else '0'+T[5]]+T[6:])
