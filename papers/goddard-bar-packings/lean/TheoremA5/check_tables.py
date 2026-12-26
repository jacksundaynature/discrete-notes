"""Checks that the search trees Ft and Pt of B037/Data.lean give the tables Phi and phi of
../../data/certificate_all_m.txt, read with ../../programs/check_all_m.py.

    python3 check_tables.py

The trees are parsed from their roots `Ft` and `Pt`, following the references to the parts
`Ft_0`, ..., `Pt_3`. The script checks that every part is used exactly once, that the keys are
strictly increasing from left to right (so that `TL.find` of `Defs.lean` is a binary search), and
that `TL.find`, run on the tree, returns the value of the certificate for every key of the
certificate and that the tree has no other key.

Exit status 0 if all checks pass, 1 otherwise."""
import os, re, sys

here = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(here, '..', '..', 'programs'))
import check_all_m as cm

ck = cm.Check(cm.load(os.path.join(here, '..', '..', 'data', 'certificate_all_m.txt')))
K = 2
TY = '.<=>^|v'
ti = {c: i for i, c in enumerate(TY)}


def key7(l):
    a = 0
    for t in l:
        a = a * 7 + t
    return a


# the tables as the Lean file should contain them
Ft = {}
for (p, c, g), v in ck.Phi.items():
    d = {ij: cv for ij, cv in g}
    code = sum((0 if (a, b) not in d else d[(a, b)] + K + 1) * w for (a, b), w in (((0, 1), 1), ((0, 2), 6), ((1, 2), 36)))
    k = (key7([ti[t] for t in p]) * 343 + key7([ti[t] for t in c])) * 216 + code
    assert k not in Ft
    Ft[k] = [int(x) for x in v]
Pt = {}
for line in open(os.path.join(here, '..', '..', 'data', 'certificate_all_m.txt')):
    t = line.split()
    if t and t[0] == 'P':
        k = key7([ti[c] for c in t[1]])
        assert k not in Pt
        Pt[k] = [int(t[2]), int(t[3])]

# the definitions of the Lean file
src = open(os.path.join(here, 'B037', 'Data.lean')).read()
defs = {}
for line in src.split('\n'):
    m = re.match(r'noncomputable def ((?:Ft|Pt)(?:_\d+)?) : TL := (.*)$', line)
    if m:
        assert m.group(1) not in defs, m.group(1)
        defs[m.group(1)] = m.group(2)

TOK = re.compile(r'\s*(\(|\)|\.node|\.leaf|\[[^\]]*\]|-?\d+|[A-Za-z_][A-Za-z_0-9]*)')


def tokens(s):
    out, i = [], 0
    while i < len(s):
        m = TOK.match(s, i)
        if not m:
            if s[i:].strip() == '':
                break
            raise ValueError('cannot parse at: ' + s[i:i + 40])
        out.append(m.group(1))
        i = m.end()
    return out


used = []


def parse(toks, pos):
    """A tree as ('leaf',) or ('node', l, k, v, r); references to parts are expanded."""
    t = toks[pos]
    if t == '(':
        tree, pos = parse(toks, pos + 1)
        assert toks[pos] == ')', toks[pos]
        return tree, pos + 1
    if t == '.leaf':
        return ('leaf',), pos + 1
    if t == '.node':
        l, pos = parse(toks, pos + 1)
        k = int(toks[pos])
        v = [int(x.strip().strip('()')) for x in toks[pos + 1][1:-1].split(',')]
        r, pos = parse(toks, pos + 2)
        return ('node', l, k, v, r), pos
    assert t in defs, t
    used.append(t)
    return tree_of(t), pos + 1


def tree_of(name):
    toks = tokens(defs[name])
    tree, pos = parse(toks, 0)
    assert pos == len(toks), name
    return tree


def inorder(tree, out):
    """The entries from left to right, with an explicit stack (the trees are deep)."""
    stack, node = [], tree
    while stack or node[0] == 'node':
        while node[0] == 'node':
            stack.append(node)
            node = node[1]
        node = stack.pop()
        out.append((node[2], node[3]))
        node = node[4]
    return out


def find(tree, x):
    """`TL.find` of `Defs.lean`."""
    while tree[0] == 'node':
        _, l, k, v, r = tree
        if x < k:
            tree = l
        elif k < x:
            tree = r
        else:
            return v
    return None


ok = True
for root, table in (('Ft', Ft), ('Pt', Pt)):
    used.clear()
    tree = tree_of(root)
    parts = sorted(n for n in defs if n.startswith(root + '_'))
    if sorted(used) != parts:
        print('%s: parts used %s, parts defined %s' % (root, sorted(used), parts))
        ok = False
    entries = inorder(tree, [])
    keys = [k for k, _ in entries]
    if any(a >= b for a, b in zip(keys, keys[1:])):
        print('%s: the keys are not strictly increasing from left to right' % root)
        ok = False
    if set(keys) != set(table):
        print('%s: the keys of the tree differ from those of the certificate' % root)
        ok = False
    bad = [k for k in table if find(tree, k) != table[k]]
    if bad:
        print('%s: TL.find gives a wrong value for %d keys, e.g. %d' % (root, len(bad), bad[0]))
        ok = False
    print('%s: %d entries in the tree, %d in the certificate' % (root, len(entries), len(table)))
print('the trees agree with the certificate' if ok else 'MISMATCH')
sys.exit(0 if ok else 1)
