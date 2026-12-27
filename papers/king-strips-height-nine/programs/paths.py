"""Follow each token's path separately and tabulate subtree sizes."""
from collections import Counter, defaultdict
from pathlib import Path


def verify(rows, n, expected):
    if n == 28:
        quarters = [rows]
        turn = str.maketrans('78946123','96382741')
        for _ in range(3):
            quarters.append([''.join(col).translate(turn) for col in zip(*quarters[-1][::-1])])
        rows = [l+r for a,b in [(0,1),(3,2)] for l,r in zip(quarters[a],quarters[b])]
    height = len(rows)
    cells = {complex(x,y): k for y,line in enumerate(rows) for x,k in enumerate(line)}
    direction = dict(zip('78946123',(-1-1j,-1j,1-1j,-1,1,-1+1j,1j,1+1j)))
    sizes = Counter()
    incoming = defaultdict(set)
    for start in cells:
        v = start
        path = set()
        while True:
            if v in path or v not in cells:
                raise ValueError('invalid path')
            path.add(v)
            sizes[v] += 1
            if cells[v] == 'X':
                break
            dest = v + direction[cells[v]]
            incoming[dest].add(v)
            v = dest
    for v, kids in incoming.items():
        total = 1
        for s in sorted(sizes[u] for u in kids):
            if s > total:
                raise ValueError('absorption')
            total += s
        if total != sizes[v]:
            raise ValueError('subtree')
    roots = sorted(sizes[v] for v in cells if cells[v] == 'X')
    if roots != expected or len(cells) != height*n:
        raise ValueError('result')
    print(f'{height}x{n}: {sum(sizes.values())} vertex visits, {len(roots)} roots')


for n, sizes in [(21,[47,51,52,52,56,56,63,64]),(28,[64]*4+[66]*8),
                 (21,[60,64,65]),(22,[66]*3),(29,[64,65,66,66])]:
    name = str(n) if len(sizes) > 4 else '9x'+str(n)
    verify(Path('certs/'+name+'.txt').read_text(encoding='ascii').splitlines(),n,sizes)
