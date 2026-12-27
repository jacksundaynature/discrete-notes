"""Construct in depth order. Check the actual trees and edge differences."""
from check import signature, require


def make(name, t):
    h = 4*t + dict(A=2, B=1, C=3, D=2)[name]
    n = dict(A=12*t+5, B=8*t+5, C=8*t+11, D=8*t+9)[name]
    m = n - h - 1
    c = h // 2
    labels = [i//2 if i%2 == 0 else n-1-i//2 for i in range(h+1)]
    parents = list(range(-1, h))
    sizes = []

    def add(parent, branch):
        x, *kids = branch if isinstance(branch, tuple) else (branch,)
        root = len(labels)
        parents.append(parent)
        labels.append(c + x)
        for sub in kids:
            add(root, sub)

    special = {
        'B': [(3*t+3, t+1, t+2)],
        'C': [(3*t+5, t+3, t+4), (3*t+6, t+1, t+2), 3*t+7],
        'D': [(3*t+4, (t+2, 3*t+5, 3*t+6), t+3), t+1],
    }
    for i in range(h):
        j = i//2
        if name == 'A':
            if i < 2:
                branch = 4*t+1 if i == 0 else 6*t+2
            elif i < 2*t+2:
                k = j-1
                if i % 2:
                    branch = (2*t+1+k, 2*t-k, 8*t+2-k)
                else:
                    branch = (4*t-k, 1+k, 4*t+2+k)
            else:
                k = j-t-1
                branch = 5*t+2+k if i%2 else 7*t+2-k
        elif i < 2*t:
            branch = (m+1)//2 + (1+j if i%2 else -j)
        elif i < h-2*t:
            branch = special[name][i-2*t]
        else:
            r = (h-1-i)//2
            branch = m-r if i%2 else 1+r
        before = len(labels)
        add(i, branch)
        sizes.append(len(labels)-before)
    require(len(labels) == n, 'order')
    pattern = {'A': [1,1]+[3]*(2*t)+[1]*(2*t),
               'B': [1]*(2*t)+[3]+[1]*(2*t),
               'C': [1]*(2*t)+[3,3]+[1]*(2*t+1),
               'D': [1]*(2*t)+[5]+[1]*(2*t+1)}
    require(sizes == pattern[name], 'depth pattern')
    return parents, labels, h


for name in 'ABCD':
    for t in range(1, 101):
        parents, labels, h = make(name, t)
        signature(parents, labels, h)
        if t == (2 if name == 'A' else 1):
            print(name, 'example', *labels)
        for u, v, reason in [(h+1, h+2, 'differences'), (0, len(labels)-1, 'pin')]:
            bad = labels.copy()
            bad[u], bad[v] = bad[v], bad[u]
            if reason == 'pin':
                # Complementation preserves all differences.
                bad = [len(labels)-1-x for x in labels]
            try:
                signature(parents, bad, h)
            except ValueError as err:
                require(str(err) == reason, 'wrong reason')
            else:
                raise ValueError('accepted mutation')
    print(name, 't = 1..100: 100 passed, 100 side swaps and 100 complements rejected')
