# Negative answer to Question 4: an exact antiferromagnetic Potts counterexample

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review, but an attempt of Codex at Question 4 of arXiv:2411.06541v2. The case $`q=4`$, $`d=2`$, $`0\le\beta\lt1`$ proved here was already in a record of Zixuan He registered on 2026-12-01 (doi:10.5281/zenodo.24701498), which the search in Section 5 did not find. [AMR-2026-098](../papers/potts-product-image-convexity/paper.md) treats all $`q`$ and $`d`$. Nothing else was changed in this copy. SHA-256 of the original report: `8eff3ed45bfcc214865e97ba1e11869b83967e4ffe880bdf13d5968d4eb3a660`.

**PROVED.** Question 4 has a negative answer. For
\[
q=4,\qquad d=2,\qquad \beta=\frac12,\qquad
A=\mathbf1_4\mathbf1_4^\top-\frac12 I_4,
\]
the set \(F^{\mathrm{prod}}_{A,2}\) is not convex.

Two attainable points are
\[
x=\left(\frac13,\frac16,\frac16,\frac13\right),
\qquad
y=\left(\frac13,\frac14,\frac14,\frac16\right).
\]
Their midpoint
\[
z=\frac{x+y}{2}
 =\left(\frac13,\frac5{24},\frac5{24},\frac14\right)
\]
is unattainable by every product measure. A complete proof follows, together with two independently implemented exact checkers.

No novelty or priority claim is made.

## 1. Source definitions and quantifiers

The source is Liu–Mani–Pernice, *Counterexamples to a Weitz-Style Reduction for Multispin Systems*, arXiv:2411.06541v2, revised 8 February 2025. The relevant locations are equations (1)–(2), page 3; Definition 2, page 5; and Question 4, page 12. [Source paper](https://arxiv.org/pdf/2411.06541)

For a distribution \(\nu\) on \([q]^d\), its defining equations are
\[
F_{A,d,c}(\nu)\overset{\mathrm{def}}=
\frac{G_c(\nu)}{\sum_{b\in[q]}G_b(\nu)},
\qquad \forall c\in[q],
\tag{1}
\]
and
\[
G_{A,d,c}(\nu)\overset{\mathrm{def}}=
\mathbb E_{\tau\sim\nu}
\left[\prod_{i=1}^{d}A_{c,\tau(i)}\right],
\qquad \forall c\in[q].
\tag{2}
\]

Definition 2 applies to integers \(d,q\ge2\) and symmetric
\(A\in\mathbb R_{\ge0}^{q\times q}\), and defines
\[
F^{\mathrm{prod}}_{A,d}\overset{\mathrm{def}}=
\left\{F_A(\nu):
\nu\text{ is a product measure over }[q]^d\right\}
\subseteq\triangle_q,
\tag{5}
\]
\[
F_{A,d}\overset{\mathrm{def}}=
\left\{F_A(\mu):
\mu\text{ is an arbitrary measure over }[q]^d\right\}
\subseteq\triangle_q.
\tag{6}
\]

Question 4 specifies
\[
q\in\mathbb Z,\quad q\ge3,\qquad
A=\mathbf1_q\mathbf1_q^\top-(1-\beta)I_q,\qquad
\max\left\{0,1-\frac{q}{d+1}\right\}\le\beta\le1,
\]
and asks:

> “Then, is \(F^{\mathrm{prod}}_{A,d}\) a convex set?”

Thus \(d\ge2\) is inherited from Definition 2. The question imposes neither identical input factors nor strictly positive input probabilities. [Definition 2 and Question 4](https://arxiv.org/pdf/2411.06541)

The proposed parameters satisfy every condition:
\[
q=4\ge3,\qquad d=2\ge2,\qquad
\max\left\{0,1-\frac43\right\}=0
\le\frac12\le1.
\]
Every entry of \(A\) is positive, so all normalizing denominators below are positive.

## 2. Complete proof

Write \(e_c=\delta_c\), and abbreviate
\[
F(u,v)=F_{A,2}(u\otimes v),
\qquad u,v\in\triangle_4.
\]

### 2.1. Product recursion and its equality condition — PROVED

Because \(A_{c,c}=1/2\) and \(A_{c,b}=1\) for \(b\ne c\),
\[
G_c(u,v)=
\left(1-\frac{u_c}{2}\right)
\left(1-\frac{v_c}{2}\right).
\tag{7}
\]
Consequently,
\[
Z(u,v):=\sum_{c=1}^{4}G_c(u,v)
=3+\frac14\sum_{c=1}^{4}u_cv_c
\ge3.
\tag{8}
\]

Also \(G_1(u,v)\le1\), hence
\[
F_1(u,v)=\frac{G_1(u,v)}{Z(u,v)}\le\frac13.
\tag{9}
\]

Equality in (9) forces both \(G_1=1\) and \(Z=3\). The first condition gives
\[
u_1=v_1=0.
\tag{10}
\]
The second gives \(\sum_cu_cv_c=0\). Since every summand is nonnegative,
\[
u_cv_c=0\qquad(c=1,2,3,4).
\tag{11}
\]
Thus the two input distributions have disjoint supports.

Under these conditions, (7) simplifies to
\[
G_c=1-\frac{u_c+v_c}{2},
\qquad Z=3.
\tag{12}
\]

### 2.2. Two attainable points — PROVED

Choose
\[
\nu^{(0)}=e_2\otimes e_3,
\qquad
\nu^{(1)}=e_4\otimes\frac{e_2+e_3}{2}.
\]
Both are product measures.

Equation (7) gives
\[
G(\nu^{(0)})=
\left(1,\frac12,\frac12,1\right),
\qquad
G(\nu^{(1)})=
\left(1,\frac34,\frac34,\frac12\right).
\]
Both vectors sum to \(3\). Therefore
\[
F_A(\nu^{(0)})=
\left(\frac13,\frac16,\frac16,\frac13\right)=x,
\]
\[
F_A(\nu^{(1)})=
\left(\frac13,\frac14,\frac14,\frac16\right)=y.
\]

### 2.3. Their midpoint is unattainable — PROVED

Suppose, for contradiction, that some \(u,v\in\triangle_4\) satisfy
\[
F(u,v)=z=
\left(\frac13,\frac5{24},\frac5{24},\frac14\right).
\]
Since \(z_1=1/3\), equations (10)–(12) apply. In particular,
\[
u_c+v_c=2(1-3z_c),
\]
so
\[
(u_2+v_2,\ u_3+v_3,\ u_4+v_4)
=\left(\frac34,\frac34,\frac12\right).
\tag{13}
\]

By disjointness of the supports, each \(u_c\), for \(c=2,3,4\), must equal either zero or the corresponding entry of (13). Since \(u_1=0\) and \(\sum_cu_c=1\), some subset of
\[
\left\{\frac34,\frac34,\frac12\right\}
\]
would have to sum to \(1\).

Its possible subset sums are exactly
\[
0,\quad \frac12,\quad \frac34,\quad
\frac54,\quad \frac32,\quad 2.
\]
None equals \(1\), a contradiction. Hence
\[
z\notin F^{\mathrm{prod}}_{A,2}.
\]

Since \(x,y\in F^{\mathrm{prod}}_{A,2}\) but
\((x+y)/2\notin F^{\mathrm{prod}}_{A,2}\), this set is not convex. **This completely refutes the universal assertion in Question 4.** \(\square\)

## 3. Extension to every \(\boldsymbol{0\le\beta<1}\) at \(\boldsymbol{q=4,d=2}\) — PROVED

The same construction works throughout this interval.

Put \(s=1-\beta>0\) and \(K=4-2s=2+2\beta\). Then
\[
G_c=(1-su_c)(1-sv_c),
\qquad
Z=K+s^2\sum_cu_cv_c.
\]
Thus \(F_1\le1/K\), with equality forcing \(u_1=v_1=0\) and disjoint supports.

The same two input measures yield
\[
x_\beta=\frac1K(1,\beta,\beta,1),
\qquad
y_\beta=\frac1K
\left(1,\frac{1+\beta}{2},\frac{1+\beta}{2},\beta\right).
\]
Their midpoint is
\[
z_\beta=\frac1K
\left(1,\frac{1+3\beta}{4},
          \frac{1+3\beta}{4},
          \frac{1+\beta}{2}\right).
\]
Any product preimage would satisfy
\[
(u_2+v_2,u_3+v_3,u_4+v_4)
=\frac1s(1-Kz_{\beta,c})_{c=2,3,4}
=\left(\frac34,\frac34,\frac12\right),
\]
giving the same contradiction.

Therefore \(F^{\mathrm{prod}}_{A,2}\) is nonconvex for \(q=4\) and every \(0\le\beta<1\). All these parameters satisfy Question 4’s temperature inequality. At \(\beta=1\), the image is the singleton uniform distribution.

## 4. Exact computational verification — COMPUTED

Two standalone checkers were written and executed successfully:

| Checker | Endpoint calculation | Nonmembership calculation | Result |
|---|---|---|---|
| A | Direct enumeration of all \(4^2=16\) neighbor configurations, using `Fraction` | All \(2^3=8\) forced support assignments | PASS |
| B | Symbolic matrix recursion over \(\mathbb Q\), using SymPy | Gröbner basis of the necessary polynomial equations is \([1]\) | PASS |

Neither implementation imports the other or reads its output. Their independence is algorithmic and implementation independence; separate authorship is not claimed.

Checker B also verifies the symbolic identity
\[
Z-3G_1
=\frac14\left(
\sum_cu_cv_c+3u_1(2-v_1)+6v_1
\right).
\tag{14}
\]
On \(\triangle_4\times\triangle_4\), every displayed term is nonnegative and \(2-v_1\ge1\). Thus (14) independently certifies the equality reduction used before the polynomial infeasibility calculation.

These computations concern exactly \((q,d,\beta)=(4,2,1/2)\). There was no parameter-grid search or floating-point optimization. The universal nonmembership conclusion follows from the proof, rather than bounded positive computation.

The checkers ran sequentially under Python 3.9.6; Checker B used SymPy 1.14.0. Measured peak resident memory was respectively \(11{,}714{,}560\) and \(52{,}461{,}568\) bytes, both below 3 GB. An optional attempt to impose a 2 GiB address-space limit failed with `ValueError: current limit exceeds maximum limit`; no further limit-setting attempt was made. Neither `nice` nor `ps` was used.

### Checker A: `check_fraction.py`

```python
"""Exact checker A: joint-law enumeration and subset sums."""
from fractions import Fraction as F
from itertools import product


def image(rows):
    assert len(rows) == 2
    for row in rows:
        assert len(row) == 4 and sum(row) == 1 and min(row) >= 0
    weights = []
    for root in range(4):
        total = F(0)
        for left, right in product(range(4), repeat=2):
            a = F(1, 2) if root == left else F(1)
            b = F(1, 2) if root == right else F(1)
            total += rows[0][left] * rows[1][right] * a * b
        weights.append(total)
    return tuple(w / sum(weights) for w in weights)


x = image(((F(0), F(1), F(0), F(0)),
           (F(0), F(0), F(1), F(0))))
y = image(((F(0), F(0), F(0), F(1)),
           (F(0), F(1, 2), F(1, 2), F(0))))
assert x == (F(1, 3), F(1, 6), F(1, 6), F(1, 3))
assert y == (F(1, 3), F(1, 4), F(1, 4), F(1, 6))
z = tuple((a + b) / 2 for a, b in zip(x, y))
assert z == (F(1, 3), F(5, 24), F(5, 24), F(1, 4))
assert max(F(0), 1 - F(4, 3)) <= F(1, 2) <= 1

# The proved equality condition forces disjoint supports.
deficits = tuple(2 * (1 - 3 * value) for value in z[1:])
assert deficits == (F(3, 4), F(3, 4), F(1, 2))
sums = sorted({
    sum((a * b for a, b in zip(bits, deficits)), F(0))
    for bits in product((0, 1), repeat=3)
})
assert F(1) not in sums
print("CHECKER A: PASS")
print("subset sums:", ", ".join(map(str, sums)))
```

Its exact subset-sum output was
```text
0, 1/2, 3/4, 5/4, 3/2, 2
```

### Checker B: `check_polynomial.py`

```python
"""Exact checker B: symbolic recursion and polynomial infeasibility."""
import sympy as S

u = S.symbols("u1:5")
v = S.symbols("v1:5")
variables = u + v
A = S.ones(4) - S.eye(4) / 2
left, right = A * S.Matrix(u), A * S.Matrix(v)
G = S.Matrix([left[i] * right[i] for i in range(4)])
Z = sum(G)
normalization = [sum(u) - 1, sum(v) - 1]
linear_ideal = S.groebner(normalization, *variables, domain=S.QQ)


def zero_mod_normalization(expr):
    return linear_ideal.reduce(S.expand(expr))[1] == 0


dot = sum(a * b for a, b in zip(u, v))
assert zero_mod_normalization(Z - (3 + dot / 4))
assert zero_mod_normalization(
    G[0] - (1 - u[0] / 2) * (1 - v[0] / 2)
)
positive_terms = (
    dot + 3 * u[0] * (2 - v[0]) + 6 * v[0]
) / 4
assert zero_mod_normalization(Z - 3 * G[0] - positive_terms)

points = [
    dict(zip(variables, (0, 1, 0, 0, 0, 0, 1, 0))),
    dict(zip(variables, (
        0, 0, 0, 1, 0, S.Rational(1, 2), S.Rational(1, 2), 0
    )))
]
outputs = [G.subs(p) / Z.subs(p) for p in points]
target = (outputs[0] + outputs[1]) / 2
assert target == S.Matrix([
    S.Rational(1, 3), S.Rational(5, 24),
    S.Rational(5, 24), S.Rational(1, 4)
])

# Equality in the nonnegative identity forces these conditions.
equations = normalization + [u[0], v[0]]
equations += [a * b for a, b in zip(u, v)]
equations += [G[i] - target[i] * Z for i in range(4)]
basis = S.groebner(equations, *variables, domain=S.QQ)
assert list(basis) == [S.Integer(1)]
assert max(S.Integer(0), 1 - S.Rational(4, 3)) <= S.Rational(1, 2) <= 1
print("CHECKER B: PASS")
print("Groebner basis over QQ:", list(basis))
```

Its exact infeasibility output was
```text
CHECKER B: PASS
Groebner basis over QQ: [1]
```

The basis \([1]\) means the necessary polynomial equations have no simultaneous solution even over \(\mathbb C\), hence no admissible real product preimage.

## 5. Later-literature and prior-work check

**SEARCH RESULT, not a mathematical proof of absence.** Searches performed on 26 December 2026, completed by the locally read time **10:45:25 JST**, did not locate a later resolution of Question 4.

The web queries included:

- `"2411.06541" "Question 4"`
- `"2411.06541" convexity`
- `"2411.06541" "convexity" "2026"`
- `"2411.06541" "counterexample" antiferromagnetic`
- `"antiferromagnetic Potts" "nonconvex"`
- `"antiferromagnetic Potts" "convexity" "belief"`
- `"Potts" "convexity" "Question 4"`

The arXiv record inspected still identifies v2 as the latest source revision. [Source version history](https://arxiv.org/abs/2411.06541)

Two later related works were checked:

- *Rapid mixing of Potts Glauber dynamics throughout uniqueness*, arXiv:2610.42059, studies the **ferromagnetic** model; its stated results do not resolve this antiferromagnetic image-convexity question. [Abstract](https://arxiv.org/abs/2610.42059)
- *A Spectral Local-to-Global Principle for Spin Systems on Graphs with Girth At Least Five*, arXiv:2608.25491v2, proves mixing results including antiferromagnetic Potts models. Its Remark 6 describes a method avoiding the Weitz-style obstruction; the inspected material does not resolve Question 4. [Paper, Remark 6](https://arxiv.org/pdf/2608.25491)

Additional searches covered OEIS-indexed pages and the specified GitHub repositories. Exact GitHub searches returned no matches for `2411.06541` in either trureturing issues or Left to Solve pull requests. Searches for `Potts convexity` in trureturing and for `Potts` or `Weitz` in Left to Solve pull requests located no resolution of this question. The broad trureturing `Potts` search was limited to its first 30 results. These are bounded searches and establish no priority claim.

**CONJECTURED:** none. The negative answer above rests on the complete argument in §2; the exact computations independently corroborate its explicit certificate.