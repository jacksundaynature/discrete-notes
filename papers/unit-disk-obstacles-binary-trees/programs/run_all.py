import sys, random, json, time
from obst import *
def tot(acc, e):
    for k, v in e.items(): acc[k] = acc.get(k, 0) + v
def main(mode, *a):
    acc = {}; t0 = time.time()
    if mode == 'exh':
        nmax = int(a[0])
        for n in range(1, nmax+1):
            mw = md = 0
            for T in all_trees(n):
                e, info = check(T); tot(acc, e); mw = max(mw, info['width']); md = max(md, info['disks'])
            print('n=%d trees=%d maxdisks=%d maxwidth=%d errors=%d' % (n, len(all_trees(n)), md, mw, sum(acc.values())), flush=True)
    elif mode == 'rand':
        seed, count, nmax = map(int, a); random.seed(seed); worst = 0
        for it in range(count):
            n = random.randint(14, nmax); m = random.choice(['uniform','balanced','skinny','mixed'])
            T = random_tree(n, m); e, info = check(T); tot(acc, e); worst = max(worst, info['disks']/info['n'])
        print('random trees=%d n in [14,%d] max disks/n=%.2f' % (count, nmax, worst))
    elif mode == 'family':
        for name, T in [('path50', path(50)), ('path200', path(200)), ('complete5', complete(5)), ('complete7', complete(7)),
                        ('skinny150', (random.seed(7), random_tree(150, 'skinny'))[1])]:
            e, info = check(T, full_planarity=info_small(T)); tot(acc, e)
            print(name, info['n'], 'disks', info['disks'], 'width', info['width'], 'errors', sum(e.values()), flush=True)
    elif mode == 'control':
        for var in [dict(factor=1), dict(factor=2), dict(no_row=True), dict(no_beyond=True), dict(no_contour=True)]:
            acc = {}; random.seed(11)
            for n in range(1, 10):
                for T in all_trees(n): tot(acc, check(T, var, False)[0])
            for it in range(200):
                T = random_tree(random.randint(14, 40), random.choice(['uniform','balanced','skinny','mixed']))
                tot(acc, check(T, var, False)[0])
            print(var, {k: v for k, v in acc.items() if v}, flush=True)
        return
    print(json.dumps(acc)); print('seconds %.0f' % (time.time()-t0))
def info_small(T): return size(T) <= 130
main(*sys.argv[1:])
