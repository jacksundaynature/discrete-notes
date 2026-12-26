"""Standalone check (no shared code): Z8-additive codes on 4 coordinates, Gray images of length 16."""
def phi(u):                       # Carlet map for Z8 written out as a table
    u0, u1, u2 = u & 1, u >> 1 & 1, u >> 2
    return [u2, u2 ^ u0, u2 ^ u1, u2 ^ u0 ^ u1]
def report(r1, r2):
    code = {tuple((a * x + b * y) % 8 for x, y in zip(r1, r2)) for a in range(8) for b in range(8)}
    B = sorted(int("".join(str(bit) for u in c for bit in phi(u)), 2) for c in code)
    dist = sorted({bin(a ^ b).count("1") for a in B for b in B if a != b})
    span = {0}
    for v in B:
        if v not in span:
            span |= {v ^ w for w in span}
    S = set(B)
    ker = [u for u in S if all(u ^ v in S for v in S)]
    print("rows", r1, r2, "codewords", len(code), "distances", dist, "rank", len(span).bit_length() - 1,
          "kernel", len(ker).bit_length() - 1, "all-odd words", sum(all(x & 1 for x in c) for c in code))
report((1, 1, 1, 1), (0, 2, 4, 6))      # the standard generator matrix of type (1,1,0)
report((1, 3, 1, 1), (0, 6, 4, 6))      # second coordinate multiplied by 3
report((1, 3, 3, 1), (0, 6, 4, 6))
report((1, 3, 1, 3), (0, 6, 4, 2))
