"""Check moves in the whole board, and emit exact edge tests on request."""
import sys

A = [12, 8, 11, 10, 16, 15, 20, 25, 7, 2, 3, 4, 6, 1, 5, 0]
B = [17, 21, 13, 9, 18, 14, 19, 24, 22, 23, 26, 30, 27, 28, 31]
C = [42, 43, 46, 45, 41, 36, 40, 35, 47, 52, 51, 50, 48, 49, 53, 54]
D = [37, 32, 33, 29, 38, 34, 39, 44]


def cell(label, a=0, b=0):
    assert 0 <= label < 55
    return label % 5 + a, label // 5 + b


def moves(row, a, b):
    step = 1
    while step < len(row):
        for i in range(step, len(row), 2 * step):
            yield cell(row[i], a, b), cell(row[i-step], a, b)
        step *= 2


def play(cells, transfers):
    height = dict.fromkeys(cells, 1)
    for x, y in transfers:
        if x not in height or y not in height:
            raise ValueError("empty or missing cell")
        if sorted([x[0]-y[0], x[1]-y[1], sum(y)-sum(x)]) != [-1, 0, 1]:
            raise ValueError("nonedge")
        if height[x] > height[y]:
            raise ValueError("too heavy")
        height[y] += height.pop(x)
    return height


def reject(seq, reason):
    try:
        play(board, seq)
    except ValueError as e:
        assert str(e) == reason
        return
    raise AssertionError("bad move accepted")


board = [(q, r) for q in range(10) for r in range(22)]
assert sorted(A+B+C+D) == list(range(55))
if sys.argv[1:] == ["controls"]:
    for n in range(28, 33):
        tail = (B+[32])[:n-16]
        support = list(map(cell, A+tail))
        seq = list(moves(A, 0, 0)) + list(moves(tail, 0, 0))
        seq.append((cell(17), cell(12)))
        assert play(support, seq) == {cell(12): n}
        for replacement in [None, (9, 21), (5, 3) if n == 32 else (2, 7)]:
            cells = set(support)
            if replacement:
                cells.remove((0, 0))
                cells.add(replacement)
            assert len(cells) == n
            print(22, 32, n, int(replacement is None), *sorted(q+10*r for q,r in cells))
else:
    seq = []
    for a in (0, 5):
        for b in (0, 11):
            for row in (A, B, C, D):
                seq.extend(moves(row, a, b))
            seq.append((cell(17, a, b), cell(12, a, b)))
            seq.append((cell(37, a, b), cell(42, a, b)))
    result = play(board, seq)
    assert len(seq) == 212 and len(result) == 8 and sum(result.values()) == 220
    assert sorted(result.values()) == [24]*4+[31]*4
    print("moves", len(seq), "final", sorted(result.items()))
    reject([((9, 0), (0, 1))], "nonedge")
    reject([((0, 0), (0, 1)), ((0, 1), (1, 1))], "too heavy")
    reject([((0, 0), (0, 1)), ((1, 0), (0, 0))], "empty or missing cell")
    assert len(play(board, seq[:-1])) == 9
    print("nonedge, overload, empty destination and shortened play detected")
