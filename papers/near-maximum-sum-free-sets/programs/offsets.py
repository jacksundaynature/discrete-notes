"""Test equations using exactly one new offset in the reflected model."""
cases = 0
for s in range(3, 17):
    for t in range(7, 36):
        p = s*t + 1
        offsets = set(range(t + 1)) - {1, t - 1}
        sums = {0}
        for h in range(1, s):
            sums = {x + y for x in sums for y in offsets}
            if h >= 2 and sums != set(range(h*t + 1)) - {1, h*t - 1}:
                raise ValueError((s, t, h))
        for x in set(range(p)) - offsets:
            direct = (1 - x) % p in sums
            reflected = (x - t + 1) % p in sums
            if x == p - 3 and (reflected or not direct):
                raise ValueError("wrong endpoint control")
            if not (direct if x == 1 or x >= p - 3 else reflected):
                raise ValueError((s, t, x))
        cases += 1
print("Integer models:", cases)
print("At p-3 the reflected choice failed and the direct choice worked in every model.")
