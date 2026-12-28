"""Constant-term tests of the two variational identities. Standard library only."""
from fractions import Fraction as Q


def require(ok):
    if not ok:
        raise ArithmeticError("identity failed")


def multiply(a, b):
    c = [0] * (len(a) + len(b) - 1)
    for i, x in enumerate(a):
        for j, y in enumerate(b):
            c[i+j] += x*y
    return c


def power(a, m):
    b = [1]
    for _ in range(m):
        b = multiply(b, a)
    return b


def moments(c, m):
    # Coefficient matching in R^m times the conjugate of R^(m-1).
    n = len(c) - 1
    u, v = power(c, m), power(c, m-1)
    energy = sum(x*x for x in u)
    gap = energy - sum(x*y for x, y in zip(u, u[1:]))
    dual = [sum(x*y for x, y in zip(u[j:], v)) for j in range(n+2)]
    return energy, gap, dual


def endpoint_tests():
    for n in range(1, 33):
        for m in range(1, 6):
            # Reciprocal trial with no stationarity assumption.
            c = [1 + (j*(n-j) % 7) for j in range(n+1)]
            energy, gap, dual = moments(c, m)
            parts = [x*(dual[j]-dual[j+1]) for j, x in enumerate(c)]
            require(sum(parts) == gap)
            require((m*n-1)*gap + energy == 2*m*sum(j*x for j, x in enumerate(parts)))
            if n >= 2:
                # A false control: imposing the final optimum identity on a trial.
                wrong_energy, wrong_gap, _ = moments([1] + [0]*(n-1) + [1], m)
                require((m*n+1)*wrong_gap != wrong_energy)
        energy, gap, dual = moments([1]*(n+1), 1)
        require(dual == [1]*(n+1)+[0] and gap == 1 and energy == n+1)
    print("Exact shift and derivative identities: N=1..32, p=2,4,6,8,10")
    print("Hilbert optimum: 32 passed. Nonoptimal moment controls rejected: 155/155")


def quartic_test():
    # Unnormalized R=1+t*z+z^2. Reduce the quartic expressions using t^3=3t^2-6t+3.
    def values(t):
        energy, gap, dual = moments([1, t, 1], 2)
        return dual + [energy - 5*gap, gap - (dual[2]-dual[3])]
    def reduce_at_root(k):
        # Interpolate the polynomial through degree four, then reduce.
        result = [Q(0)] * 5
        for i in range(5):
            basis = [Q(1)]
            for j in range(5):
                if i != j:
                    basis = multiply(basis, [Q(-j, i-j), Q(1, i-j)])
            for j, coef in enumerate(basis):
                result[j] += coef*values(i)[k]
        for j in (4, 3):
            for shift, coef in enumerate((3, -6, 3)):
                result[j-3+shift] += coef*result[j]
        return result[:3]
    reduced = [reduce_at_root(k) for k in range(6)]
    require(reduced[:3] == [[3, 0, 3]]*3 and reduced[3] == [0, 3, 0])
    require(reduced[4:] == [[0, 0, 0]]*2)
    require(values(1)[:3] == [6, 7, 6] and values(1)[4] != 0)
    print("Quartic N=2: exact cubic reduction passed. Equal coefficients rejected")


def projection_test():
    # For p=4, J(0)=a=3/5 and R=sqrt(1-aJ), the dual density
    # times J equals R*(J-a). Test the analytic identity after squaring.
    a = Q(3, 5)
    r = [Q(1)]
    for j in range(1, 65):
        r.append(r[-1]*(-a)*(Q(3, 2)-j)/j)
    require(multiply(r, r)[:65] == [1, -a]+[0]*63)
    # Wrong residual 1-aJ: integrate (1-aJ)*(J-a)^2/J using inner moments.
    wrong = multiply([1, -a], [a*a, -2*a, 1])
    defect = sum(x*a**abs(j-1) for j, x in enumerate(wrong))
    require(defect == -a*(1-a*a))
    print("Projection p=4: square checked to order 64. Wrong exponent defect =", defect)


if __name__ == "__main__":
    endpoint_tests()
    quartic_test()
    projection_test()
