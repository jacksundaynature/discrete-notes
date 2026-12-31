"""Verify lower bounds directly, audit the two inputs and run negative controls."""
from itertools import combinations, combinations_with_replacement
from math import factorial
from pathlib import Path
import re
import subprocess
import sys


def partitions(total, minimum=1):
    if total == 0:
        yield ()
    for j in range(minimum, total + 1):
        for other in partitions(total - j, j):
            yield (j,) + other


def values(n):
    result = set()
    for parts in partitions(n):
        denom = 1
        for j in parts:
            denom *= factorial(j)
        result.add(factorial(n) // denom)
    return sorted(result)


def require(ok, message):
    if not ok:
        raise ValueError(message)


def sidon(points):
    seen = set()
    for x, y in combinations_with_replacement(points, 2):
        if x+y in seen:
            return False
        seen.add(x+y)
    return True


def audit(a, w, jumps, goal):
    require(len(a) == len(w) == len(jumps) and set(w+jumps) <= set('01'), 'format')
    subset = [x for x, bit in zip(a, w) if bit == '1']
    require(len(subset) == jumps.count('1') == goal, 'size')
    require(sidon(subset), 'repeated sum')
    require(len({y-x for x,y in combinations(subset,2)}) == goal*(goal-1)//2, 'difference')
    return subset


def brute(a, jumps):
    best = 0
    for i, bit in enumerate(jumps[:16]):
        if any(sidon(t+(a[i],)) for t in combinations(a[:i],best)):
            best += 1
        require(best == jumps[:i+1].count('1'), 'small prefix')


def reject(exe, n, bits, k):
    proc = subprocess.run([exe, str(n)], input=bits+'\n', text=True, capture_output=True)
    require(proc.returncode == 1 and proc.stderr.strip() == f'counterexample at prefix {k}',
            'missed false upper bound')
    print('rejected false upper bound at', n, k)


paper = Path('paper.md').read_text()
exe = sys.argv[1]
reject(exe, 5, '1110011', 4)
for n, count, goal in [(17,193,96),(18,243,119)]:
    a = values(n)
    require(len(a) == count, 'universe')
    block = paper.split(f'### Order {n}\n')[1].split('```text\n')[1].split('```')[0]
    w, jumps = [''.join(''.join(re.findall('^'+label+' (.*)$', block, re.M)).split())
                for label in ('W','J')]
    s = audit(a, w, jumps, goal)
    print('order', n, 'values', count, 'points', goal, 'sums', goal*(goal+1)//2,
          'differences', goal*(goal-1)//2)
    sums = {}
    supports = set()
    for x,y in combinations_with_replacement(a,2):
        group = sums.setdefault(x+y, [])
        for u,v in group:
            supports.add(frozenset((x,y,u,v)))
        group.append((x,y))
    print('triples and quadruples', *(sum(len(t)==i for t in supports) for i in (3,4)))
    masks = iter(Path(f'output/prefix{n}.txt').read_text().splitlines())
    for k, bit in enumerate(jumps, 1):
        if bit == '1':
            audit(a[:k], next(masks), jumps[:k], jumps[:k].count('1'))
    require(next(masks, None) is None, 'extra prefix data')
    print('verified prefix witnesses at', goal, 'increments')
    brute(a,jumps)
    print('prefix maxima checked through 16')
    for x in set(a).difference(s):
        require(not sidon(s+[x]), 'extendible witness')
    print('rejected all', count-goal, 'single additions')
    # Replace a point by another to create a progression, preserving size.
    bad = set()
    progression = min(tuple(sorted(t)) for t in supports if len(t)==3)
    bad.update(progression)
    for x in a:
        if len(bad)==goal:
            break
        bad.add(x)
    try:
        audit(a, ''.join('1' if x in bad else '0' for x in a), jumps, goal)
    except ValueError as error:
        require(str(error)=='repeated sum', 'wrong failure')
        print('rejected equal-size control containing', *progression)
    else:
        raise RuntimeError('missed collision')
    reject(exe,n,jumps[:5]+'0'+jumps[6:],6)
    print('checkpoints', [(k,jumps[:k].count('1')) for k in
                          (50,100,150,180,182,193,204,214,225,243) if k<=count])
    Path(sys.argv[2],f'j{n}').write_text(jumps+'\n')
