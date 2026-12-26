import random, sys, itertools, json
import bp
from bp import *

def hull(items, blk): 
    ts=[items[i][1] for i in blk]; return min(ts), max(ts)

def run(seed, ninst, nmax, UNIT_, tmax, rule='edf', K=None, mode='all', ctrl=None):
    random.seed(seed); set_unit(UNIT_)
    stats = dict(inst=0, parts=0, l1_fail=0, l2_fail=0, l2_greedy_fail=0, l2_split_fail=0, l3_checked=0, l3_fail=0,
                 max_ratio3=0.0, l2_checked=0, maxsplit_gap=-99)
    fails = []
    for _ in range(ninst):
        n = random.randint(3, nmax)
        pool = [1,2,3,4,5,6,7,8,9,10,11,12]
        items = []
        for _ in range(n):
            r = random.random()
            s = random.choice([1,2,3,4]) if r<0.25 else random.choice([5,6,7]) if r<0.55 else random.choice([8,9,10,11,12]) if r<0.7 else random.choice(pool)
            items.append((s, random.randint(0, tmax)))
        items.sort(key=lambda x: x[1])
        D = items[-1][1] - items[0][1]
        stats['inst'] += 1
        Cblk = None
        for P in partitions(len(items)):
            if not all(feasible(items, b) for b in P): continue
            b = len(P); stats['parts'] += 1
            spans = [hull(items, blk) for blk in P]
            s = sum(r - l for l, r in spans)
            # lemma 1: Next-Fit
            nfc = part_cost(next_fit(items))
            if nfc > (2*b-1)*UNIT_ + D: stats['l1_fail'] += 1; fails.append(('L1', items, P))
            if b >= 2:
                # lemma 2 with the guessed intervals of P and P's own large placement
                ivs = spans
                large = [i for i in range(len(items)) if items[i][0]*b > CAP]
                where = {i: j for j, blk in enumerate(P) for i in blk}
                fixed = tuple(where[i] for i in large)
                res = round_cost_for_guess(items, ivs, rule, larges_fixed=fixed)
                stats['l2_checked'] += 1
                if len(large) >= b*b: stats['l2_fail'] += 1; fails.append(('L2count', items, P))
                elif res is None: stats['l2_greedy_fail'] += 1; fails.append(('L2greedy', items, P))
                else:
                    cost, (nsplit, vsplit, _, _) = res
                    stats['maxsplit_gap'] = max(stats['maxsplit_gap'], nsplit-(b-1))
                    if nsplit > b-1 or vsplit*b >= CAP*b - 0 and vsplit >= CAP: stats['l2_split_fail'] += 1; fails.append(('L2split', items, P))
                    if cost > b*UNIT_ + s + UNIT_ + D: stats['l2_fail'] += 1; fails.append(('L2cost', items, P))
            # claim (3): needs D <= s
            if mode == 'all' and D <= s and len(items) <= 6:
                if Cblk is None:
                    Cblk = block_cost(items, K or len(items), rule=rule, **(ctrl or {}))
                stats['l3_checked'] += 1
                ref = b*UNIT_ + s
                ratio = Cblk/ref
                stats['max_ratio3'] = max(stats['max_ratio3'], ratio)
                if 2*Cblk > 3*ref: stats['l3_fail'] += 1; fails.append(('L3', items, P, Cblk, ref))
    return stats, fails[:5]

if __name__ == '__main__':
    seed=int(sys.argv[1]); ninst=int(sys.argv[2]); nmax=int(sys.argv[3]); u=int(sys.argv[4]); tmax=int(sys.argv[5])
    rule=sys.argv[6] if len(sys.argv)>6 else 'edf'
    ctrl=None
    if len(sys.argv)>7:
        ctrl={'nf_only':dict(use_round=False),'round_only':dict(use_nf=False)}[sys.argv[7]]
    import os
    st, fl = run(seed, ninst, nmax, u, tmax, rule, ctrl=ctrl, mode=os.environ.get('MODE','all'))
    print(json.dumps(st)); 
    for f in fl: print(f)
