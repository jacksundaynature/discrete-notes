"""Complete check of the small certificate (lower bound 27/47, Section 7). Standard library only.
Usage: python3 check_small.py ../data/certificate_27_47.txt"""
import itertools
import sys

LR = str.maketrans('.<=>^|v', '.>=<^|v')
UD = str.maketrans('.<=>^|v', '.<=>v|^')
TR = str.maketrans('.<=>^|v', '.^|v<=>')


def lr(w): return tuple(r[::-1].translate(LR) for r in w)
def ud(w): return tuple(r.translate(UD) for r in w[::-1])
def tr(w): return tuple(''.join(c).translate(TR) for c in zip(*w))


def row_ok(s):
    return '...' not in s and all((a == '<') == (b == '=') and (a == '=') == (b == '>') for a, b in zip(s, s[1:]))


def windows():
    rows = [''.join(t) for t in itertools.product('.<=>^|v', repeat=3) if row_ok(''.join(t))]
    for w in itertools.product(rows, repeat=3):
        if all(row_ok(c) for c in tr(w)):
            yield w


def expand(records):
    table = {}
    for s, v in records.items():
        w = (s[:3], s[3:])
        for x, sign in ((w, 1), (lr(w), 1), (ud(w), -1), (lr(ud(w)), -1)):
            if table.setdefault(x, sign * v) != sign * v:
                raise SystemExit('inconsistent table')
    return table


def check(records, p=27, q=47):
    f = expand(records)
    values = []
    for w in windows():
        covered = sum(c != '.' for r in w for c in r)
        d = sum(f.get(u[:2], 0) - f.get(u[1:], 0) for u in (w, tr(w)))
        values.append(4 * (q * covered - 9 * p) - 2 * d)
    return len(values), min(values), values.count(0), sum(v < 0 for v in values)


if __name__ == '__main__':
    lines = open(sys.argv[1]).read().split('\n')
    records = {a: int(b) for a, b in (l.split() for l in lines if l and l[0] != '#')}
    print('records %d; windows %d, minimum %d, equality %d, violations %d' % ((len(records),) + check(records)))
    for key in ('..|^.v', '..^>.|'):
        changed = dict(records)
        changed[key] = changed.get(key, 0) + 1
        print('control: record', key, 'raised by 1; violations', check(changed)[3])
