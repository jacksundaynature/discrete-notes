"""Expand the keypad boards, schedule moves and replay on a fresh board."""
from collections import Counter
from heapq import heappush, heappop
from pathlib import Path


def require(ok, message):
    if not ok:
        raise ValueError(message)


def expand(rows):
    side = len(rows)
    require(all(len(line) == side for line in rows), "quadrant")
    for _ in range(2):
        # First make the top half, then append the half-turn of it.
        if len(rows) == side and len(rows[0]) == side:
            right = [''.join(col).translate(str.maketrans("12346789", "74182963"))
                     for col in zip(*rows[::-1])]
            rows = [a + b for a, b in zip(rows, right)]
        else:
            rows = rows + [line[::-1].translate(str.maketrans("12346789", "98764321"))
                           for line in rows[::-1]]
    return rows


def schedule(rows):
    parent = {}
    pending = Counter()
    for r, line in enumerate(rows):
        for c, key in enumerate(line):
            if key == 'X':
                continue
            require(key in '12346789', 'symbol')
            y, x = divmod(int(key) - 1, 3)
            target = (r + 1 - y, c + x - 1)
            require(0 <= target[0] < len(rows) and 0 <= target[1] < len(line), 'edge')
            parent[r, c] = target
            pending[target] += 1

    # Each available vertex has already received all its incoming transfers.
    ready = []
    mass = Counter()
    for v in parent:
        if pending[v] == 0:
            heappush(ready, (1, v))
    moves = []
    while ready:
        size, v = heappop(ready)
        w = parent[v]
        moves.append((v, w))
        mass[w] += size
        pending[w] -= 1
        if not pending[w] and w in parent:
            heappush(ready, (1 + mass[w], w))
    require(len(moves) == len(parent), 'cycle')
    return moves


def replay(rows, h, w, sizes):
    require(len(rows) == h and all(len(s) == w for s in rows), 'shape')
    moves = schedule(rows)
    board = [[1] * w for _ in range(h)]
    for (r, c), (i, j) in moves:
        require(max(abs(r-i), abs(c-j)) == 1, 'distance')
        require(0 < board[r][c] <= board[i][j], 'weight')
        board[i][j] += board[r][c]
        board[r][c] = 0
    live = {(r,c) for r in range(h) for c in range(w) if board[r][c]}
    require(live == {(r,c) for r in range(h) for c in range(w) if rows[r][c] == 'X'}, 'roots')
    require(all((r+dr,c+dc) not in live for r,c in live
                for dr in range(-1,2) for dc in range(-1,2) if dr or dc), 'terminal')
    require(sorted(board[r][c] for r,c in live) == sizes, 'sizes')
    return len(moves)


def reject(reason, *args):
    try:
        replay(*args)
    except ValueError as err:
        require(str(err) == reason, 'unexpected rejection: ' + str(err))
        return
    raise RuntimeError('accepted invalid input: ' + reason)


cases = [(9,21,[60,64,65]), (9,22,[66]*3), (9,29,[64,65,66,66]),
         (21,21,[47,51,52,52,56,56,63,64]), (28,28,[64]*4+[66]*8)]
for h,w,sizes in cases:
    key = str(w) if h == w else f'{h}x{w}'
    rows = Path(f'certs/{key}.txt').read_text(encoding='ascii').splitlines()
    if h == 28:
        rows = expand(rows)
    print(f'{h}x{w}: {replay(rows,h,w,sizes)} moves, sizes {sizes}')
    reject('cycle', ['64'+rows[0][2:]]+rows[1:], h,w,sizes)
    reject('edge', ['8'+rows[0][1:]]+rows[1:], h,w,sizes)
    reject('sizes', rows,h,w,sizes[:-1]+[sizes[-1]+1])
    reject('shape', rows[:-1],h,w,sizes)
reject('weight', ['66X'],1,3,[3])
reject('terminal', ['XX'],1,2,[1,1])
print('Rejected 20 certificate mutations plus illegal absorption and adjacent roots.')
