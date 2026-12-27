"""Check cuts down to arrow certificates or explicitly cited boards."""
from collections import Counter


def check(test, message):
    if not test:
        raise ValueError(message)


def volume(h, w):
    return (h*w + 65)//66


def tile(h, w, k):
    return h, w, [(0, 0, h, w, k)]


def transpose(board):
    h, w, boxes = board
    return w, h, [(c,r,b,a,k) for r,c,a,b,k in boxes]


def place(h, w, parts):
    boxes = []
    for y,x,(_,_,pieces) in parts:
        boxes.extend((r+y,c+x,a,b,k) for r,c,a,b,k in pieces)
    return h,w,boxes


def across(*parts):
    h = parts[0][0]
    offsets = []
    x = 0
    for part in parts:
        check(part[0] == h, 'height')
        offsets.append((0,x,part))
        x += part[1]
    return place(h,x,offsets)


def down(*parts):
    return transpose(across(*(transpose(p) for p in parts)))


def eight(b):
    cuts = {22:[8,7,7], 28:[8,8,8,4], 39:[8]*4+[7], 41:[33,8],
            63:[33,8,8,7,7], 72:[33,8,8,8,8,7]}
    return across(*(tile(8,j,4 if j == 33 else 1) for j in cuts[b]))


def nine(b):
    pieces = []
    while b >= 30:
        pieces.append(tile(9,22,3))
        b -= 22
    if b == 8:
        pieces.append(down(tile(4,8,1),tile(5,8,1)))
    elif b == 12:
        pieces.extend([tile(9,6,1)]*2)
    elif 15 <= b <= 20 or 23 <= b <= 28:
        pieces.extend([tile(9,6,1),nine(b-6)])
    elif b in (9,10,11,13,14):
        pieces.append(tile(9,b,2))
    elif b in (21,22,29):
        pieces.append(tile(9,b,4 if b == 29 else 3))
    else:
        raise ValueError('width')
    return across(*pieces)


def audit(board, h, w, k):
    a,b,boxes = board
    check((a,b) == (h,w), 'dimensions')
    cells = bytearray(h*w)
    for y,x,u,v,count in boxes:
        check(0 <= y < y+u <= h and 0 <= x < x+v <= w, 'bounds')
        check((min(u,v),max(u,v),count) in bases, 'base')
        for r in range(y,y+u):
            for c in range(x,x+v):
                check(cells[r*w+c] == 0, 'overlap')
                cells[r*w+c] = 1
    check(all(cells), 'hole')
    check(sum(p[4] for p in boxes) == k == volume(h,w), 'count')
    return len(boxes)


bases = {(j,8,1) for j in range(4,9)}
bases.update([(6,9,1),(7,17,2),(18,18,5),(22,22,8),(8,33,4),(15,44,10),
              (17,31,8),(25,29,11),(23,43,15),(28,28,12),(9,21,3),(9,22,3),(9,29,4)])
bases.update((9,b,2) for b in (9,10,11,13,14))
for b in range(8,150):
    audit(nine(b),9,b,(3*b+21)//22)
print('9 x b: all 142 lengths from 8 to 149')

q = tile(28,28,12)
e = tile(18,18,5)
core = tile(23,43,15)
pair = down(nine(28),nine(28))
arm = transpose(down(nine(51),nine(51)))
sq = {
    39: down(eight(39),across(tile(31,17,8),down(nine(22),tile(22,22,8)))),
    46: down(across(q,transpose(pair)),across(pair,e)),
    53: down(across(tile(17,31,8),down(eight(22),nine(22))),
             across(transpose(nine(36)),down(*[nine(44)]*4))),
    56: down(across(q,q),across(q,q)),
    59: place(59,59,[(0,0,eight(41)),(0,41,arm),(51,18,eight(41)),
                     (8,0,arm),(8,18,transpose(core))]),
    61: down(across(e,down(nine(43),nine(43))),
             across(transpose(core),transpose(nine(43)),down(tile(25,29,11),nine(29),nine(29)))),
    63: down(eight(63),across(*[transpose(nine(22))]*7),
             across(*[tile(33,8,4)]*7,down(tile(17,7,2),tile(8,7,1),tile(8,7,1)))),
    72: down(eight(72),nine(72),across(*[transpose(nine(22))]*8),across(*[tile(33,8,4)]*9))
}
band = across(down(*[tile(8,33,4)]*3),down(nine(88),across(*[tile(15,44,10)]*2)))
bottom = across(down(*[nine(22)]*6),down(down(*[across(*[tile(8,33,4)]*3)]*4),
                                         across(*[transpose(nine(22))]*11)))
rect = down(band,band,bottom)
for n,k in zip([28,39,46,53,56,59,61,63,72],[12,24,33,43,48,53,57,61,79]):
    pieces = audit(q if n == 28 else sq[n],n,n,k)
    print(f'{n}x{n}: {pieces} pieces, {k} stacks, deficit {66*k-n*n}')
print('102x121:',audit(rect,102,121,187),'pieces, 187 stacks, deficit 0')
print('102x121 multiplicities:',sorted(Counter((min(h,w),max(h,w)) for _,_,h,w,_ in rect[2]).items()))

for reason, bad in [('hole',rect[2][1:]),('overlap',rect[2]+rect[2][:1]),
                    ('base',[(0,0,102,121,187)]),('count',rect[2])]:
    try:
        audit((102,121,bad),102,121,186 if reason == 'count' else 187)
    except ValueError as err:
        check(str(err) == reason, 'wrong rejection')
    else:
        raise RuntimeError('accepted ' + reason)
print('Rejected gap, overlap, unlisted piece and incorrect total.')
