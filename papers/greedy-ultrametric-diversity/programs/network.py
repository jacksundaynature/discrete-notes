"""Build the network and compile its arc recurrence to exact integer operations."""
from collections import Counter
from fractions import Fraction as F
from itertools import combinations
from math import factorial


class Network:
    def __init__(self, n, control=None):
        self.n = n
        self.height = {}
        self.parents = {}
        h = F(0) if control == "flat" else F(1, n)
        r = F(1, 2*n) if control == "uniform" else F(1, 2*n+1)

        def add(name, height, *inputs):
            assert name not in self.height
            self.height[name] = F(height)
            self.parents[name] = inputs
            return name

        def join(name, height, left, right, share):
            return add(name, height, (left, 1-share), (right, share))

        add("root", 2)
        add("U", 2, ("root", 1))
        add("A", 0, ("U", 1))
        spine = "root"
        tips = {}
        for j in range(1, n+1):
            x = add(f"x{j}", 1, (spine, 1))
            spine = add(f"y{j}", 1, (x, 1))
            tips[j] = join(f"c{j}", 1, x, spine, F(1, 2))
        add("B", 0, (spine, 1))

        for j in range(1, n+1):
            for t in [*range(1, n+1), 0]:
                level = 0 if (j, t) == (n, 0) else h
                tips[j] = add(f"v{j}.{t}", level, (tips[j], 1))
            add(f"C{j}", 0, (tips[j], 1))

        for t in range(n+1):
            level = h if t else 0
            left = f"v1.{t}"
            for i in range(2, n+1):
                share = 2*r if t == 0 and i == n else F(1, i)
                merge = join(f"M{t}.{i}", level, left, f"v{i}.{t}", share)
                if t and i == n:
                    add(f"R{t}", 0, (merge, 1))
                else:
                    left = add(f"D{t}.{i}", level, (merge, 1))
                    add(f"L{t}.{i}", 0, (left, 1))
            if t == 0:
                join("Z", 0, left, "U", F(1, 2))
                add("S", 0, ("Z", 1))

        self.children = {v: [] for v in self.height}
        for v, inputs in self.parents.items():
            for u, weight in inputs:
                self.children[u].append(v)
        self.leaves = sorted(v for v in self.height if not self.children[v])
        self.edges = sum(map(len, self.parents.values()))
        self.validate()
        self.compile()

    def validate(self):
        seen = set()
        for v, inputs in self.parents.items():
            assert len({u for u, p in inputs}) == len(inputs)
            assert all(u in seen and self.height[u] >= self.height[v] for u, p in inputs)
            assert all(0 < p <= 1 for u, p in inputs)
            assert sum(p for u, p in inputs) == int(v != "root")
            out = self.children[v]
            if not out:
                assert len(inputs) == 1 and self.height[v] == 0
            else:
                assert (len(inputs), len(out)) in [(0, 2), (1, 2), (2, 1)]
                assert any(len(self.parents[w]) == 1 for w in out)
            seen.add(v)
        assert len(self.leaves) == self.n**2 + self.n + 2

    def compile(self):
        # Each arc has a fixed denominator. Its numerator is computed per set.
        self.bits = {x: 1 << i for i, x in enumerate(self.leaves)}
        self.ops = []
        self.den = []
        slot = {}
        for v in reversed(self.height):
            child = [slot[v, w] for w in self.children[v]]
            for u, prob in self.parents[v]:
                slot[u, v] = len(self.ops)
                if not child:
                    op = (0, self.bits[v], 0, 0, 0)
                    den = 1
                elif len(child) == 1:
                    op = (1, child[0], prob.numerator, 0, 0)
                    den = self.den[child[0]] * prob.denominator
                else:
                    i, j = child
                    a, b = self.den[i], self.den[j]
                    op = (2, i, j, a, b)
                    den = a*b
                self.ops.append(op)
                self.den.append(den)

        from math import gcd
        self.scale = 1000 * self.n**3 * self.edges * len(self.height)
        raised = {v: len(self.height)-i if self.children[v] else 0
                  for i, v in enumerate(self.height)}
        self.unit = 1
        for d in self.den:
            self.unit = self.unit // gcd(self.unit, d) * d
        # The common denominator must also absorb the height scale.
        self.unit *= self.scale
        self.weights = []
        for (u, v), i in slot.items():
            base = (self.height[u]-self.height[v]) * self.scale
            assert base.denominator == 1
            delta = raised[u]-raised[v]
            assert delta > 0
            factor = self.unit // (self.scale*self.den[i])
            self.weights.append((i, int(base)*factor, delta*factor))

    def scores(self, mask):
        values = []
        for kind, i, j, a, b in self.ops:
            if kind == 0:
                x = int(bool(mask & i))
            elif kind == 1:
                x = values[i]*j
            else:
                x = a*b - (a-values[i])*(b-values[j])
            values.append(x)
        base = change = 0
        for i, length, delta in self.weights:
            base += length*values[i]
            change += delta*values[i]
        assert 0 <= change*1000*self.n**3 <= self.unit
        return base, base+change

    def mask(self, names):
        return sum(self.bits[x] for x in names)

    def choices(self, mask, mode):
        scores = {x: self.scores(mask | bit)[mode]
                  for x, bit in self.bits.items() if not mask & bit}
        return {x for x in scores if scores[x] == max(scores.values())}

    def greedy(self, mode):
        states = Counter({0: 1})
        for step in range(self.n+3):
            following = Counter()
            for mask, count in states.items():
                if step < 2:
                    expected = {"A", "B"}
                elif step == 2:
                    expected = {"S"}
                else:
                    expected = {f"R{i}" for i in range(1, self.n+1)}
                expected = {x for x in expected if not mask & self.bits[x]}
                winners = self.choices(mask, mode)
                assert winners <= expected
                if mode == 0:
                    assert winners == expected
                for x in winners:
                    following[mask | self.bits[x]] += count
            states = following
        assert len(states) == 1
        return next(iter(states)), sum(states.values())


def check(n):
    g = Network(n)
    anchors = ["A", "B", "S"]
    rows = g.mask(anchors + [f"R{i}" for i in range(1, n+1)])
    cols = g.mask(anchors + [f"C{i}" for i in range(1, n+1)])
    h, q, r = F(1, n), F(n-1, n), F(1, 2*n+1)
    expected = (6+h/2+(n-1)*(1-(1-h/2)*q**n), 5+n+h*(F(1, 2)-r))
    for mask, value in zip((rows, cols), expected):
        assert g.scores(mask)[0] == value*g.unit
    assert g.greedy(0) == (rows, 2*factorial(n))
    end, orders = g.greedy(1)
    assert end == rows
    print(f"n={n} vertices={len(g.height)} arcs={g.edges} leaves={len(g.leaves)}",
          f"orders={2*factorial(n)},{orders} G={expected[0]} O={expected[1]}")
    if n <= 4:
        target = g.scores(cols)
        count = 0
        for group in combinations(g.bits.values(), n+3):
            mask = sum(group)
            count += 1
            if mask != cols:
                base, perturbed = g.scores(mask)
                assert base < target[0] and perturbed < target[1]
        print(f"  unique column optimum in both versions over {count} budget sets")


def controls():
    for fault, competitor, expected in [("flat", "C4", (F(7, 8), F(8, 9))),
                                        ("uniform", "L1.2", (F(29, 32), F(29, 32)))]:
        g = Network(4, fault)
        mask = g.mask(["A", "B", "S"])
        before = g.scores(mask)[0]
        gains = tuple(F(g.scores(mask | g.bits[x])[0]-before, g.unit)
                      for x in ("R1", competitor))
        assert gains == expected and gains[0] <= gains[1]
        assert competitor in g.choices(mask, 0)
        print(f"control {fault}: strict preference fails, R1={gains[0]}, {competitor}={gains[1]}")


if __name__ == "__main__":
    for size in range(3, 8):
        check(size)
    controls()
