"""Minimum counts near a root, with no geometry imposed."""
from functools import lru_cache


@lru_cache(None)
def cost(n, d):
    if n == 1 or d == 0:
        return 1
    return min(cost(n - s, d) + cost(s, d - 1) for s in range(1, n // 2 + 1))


def check(actual, expected):
    if actual != expected:
        raise ValueError((actual, expected))


for n in (67, 68, 69):
    last = [s for s in range(1, n // 2 + 1) if cost(n-s, 2) + cost(s, 1) <= 25]
    print(f'n={n} C2={cost(n,2)} possible final sizes under radius-two bound: {last}')
    check(cost(n, 2), {67:25, 68:25, 69:26}[n])
    check(last, {67:[1,2,3,4,31,32,33], 68:[4,32,34], 69:[]}[n])
for n in range(31,35):
    grandchildren = cost(n,2) - cost(n,1)
    print(f'n={n} C1={cost(n,1)} C2-C1={grandchildren}')
    check((cost(n,1), grandchildren), [(6,10),(6,10),(7,10),(7,11)][n-31])
check((cost(41,2),cost(45,3)), (21,37))
print('C2(41)=21 C3(45)=37')
