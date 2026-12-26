# Independent LRAT checker (RUP steps with hints and deletions; RAT steps are rejected). usage: check_lrat.py file.cnf file.lrat
import sys
def main(cnf,lrat):
    db={}; i=0
    for l in open(cnf):
        if l[0] in 'pc': continue
        i+=1; t=[int(x) for x in l.split()]; assert t[-1]==0; db[i]=frozenset(t[:-1])
    steps=0
    for l in open(lrat):
        t=l.split()
        if not t: continue
        if t[1]=='d':
            for x in t[2:-1]: del db[int(x)]
            continue
        z=[int(x) for x in t]; a=z.index(0,1); c=frozenset(z[1:a]); h=z[a+1:-1]; assert z[-1]==0
        false={x for x in c}; done=False      # literals assumed false
        for q in h:
            if q<0: raise SystemExit("RAT step, rejected")
            r=[x for x in db[q] if x not in false]
            if not r: done=True; break
            if len(r)>1: raise SystemExit("hint %d not unit in step %d"%(q,z[0]))
            false.add(-r[0])
        if not done: raise SystemExit("step %d not verified"%z[0])
        assert z[0] not in db; db[z[0]]=c; steps+=1
        if not c: print("VERIFIED: empty clause derived,",steps,"steps"); return
    raise SystemExit("no empty clause")
main(*sys.argv[1:3])
