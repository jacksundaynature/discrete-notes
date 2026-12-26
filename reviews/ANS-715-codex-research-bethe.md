**ANS-715 — Exact certificates for cubic Bethe-tree extremality at heights \(3\) and \(4\)**

> *Editorial note (2026-12-26; added on publication, not part of the report).* This is not a review but a result of Codex: the cases d = 3, h = 3 and h = 4 of Theorem 1 of [AMR-2026-089](../papers/bethe-trees-algebraic-connectivity/paper.md). Claude read the proof, found no error, and reproduced the exact certificates with a separately written program. The conjecture for all heights, which is open in this report, is proved in AMR-2026-089; an earlier proof is announced in a preprint of Z. He, see there. The program printed in the report is complete; the other files named in it are not included. In this copy the request number in the title is replaced. Nothing else was changed. SHA-256 of the original report: `9df031a66c1e56ad37602e83832f60ac805201be2a461fe0a7ba5a50b2d6ce13`.

**Proved, with exact-arithmetic computation.** Among all trees on \(22\) vertices with maximum degree at most \(3\), \(B_3\) uniquely maximizes algebraic connectivity. Among all such trees on \(46\) vertices, \(B_4\) uniquely maximizes algebraic connectivity.

More precisely, writing \(\alpha(T)=\lambda_2(L(T))\),
\[
\boxed{
\begin{aligned}
T\not\cong B_3,\quad |V(T)|=22
&\implies \alpha(T)<\frac{2}{21}<\alpha(B_3),\\
T\not\cong B_4,\quad |V(T)|=46
&\implies \alpha(T)<\frac{403}{10000}<\alpha(B_4).
\end{aligned}}
\]

This completes the requested finite alternative. The proof covers trees with degree-\(2\) vertices as well as trees whose degrees are only \(1\) and \(3\). The all-height conjecture remains unproved here. No novelty is claimed.

**Definitions.**

All trees are finite, simple, and unweighted. Their Laplacian is \(L=D-A\).

Let \(C_h\) be the rooted complete binary tree with \(h\) levels, so
\[
|V(C_h)|=m_h=2^h-1.
\]
The tree \(B_h\) consists of a new center joined to the roots of three copies of \(C_h\). Thus
\[
|V(B_h)|=3m_h+1=3\cdot2^h-2.
\]

The argument below replaces exhaustive enumeration of unrooted trees by exact bounds for rooted branches, followed by a complete comparison at a vertex or an edge.

**Proved — 1. Rational thresholds and rooted elimination.**

Fix a noninteger rational number \(q\in(0,1)\). An integer matrix cannot have \(q\) as an eigenvalue: its characteristic polynomial is monic with integer coefficients, and every rational root of such a polynomial is an integer.

Consequently, every integer symmetric matrix shifted by \(-qI\), including every principal submatrix considered below, is nonsingular.

For a rooted tree \(R\), with root \(o\), define
\[
D_R=L(R)+e_oe_o^{\mathsf T}.
\]
The additional diagonal entry represents an edge from the root to an external parent. Call \(R\) **\(q\)-good** when
\[
D_R-qI\succ0.
\]

Every branch obtained by deleting a vertex of a subcubic tree has at most two children at every vertex.

Suppose the root of \(R\) has \(k\in\{0,1,2\}\) child branches \(R_1,\ldots,R_k\), all \(q\)-good. Eliminating their vertices leaves a scalar root pivot
\[
p_q(R)=1+k-q-\sum_{i=1}^k\frac1{p_q(R_i)}. \tag{1}
\]
For a leaf, this gives \(p_q(R)=1-q\).

This is the Schur-complement identity: after eliminating the descendants of a child root, the corresponding inverse diagonal entry is \(1/p_q(R_i)\). In particular,
\[
D_R-qI\ \sim_{\mathrm{congruence}}\
\bigoplus_{i=1}^k(D_{R_i}-qI)\ \oplus\ [p_q(R)]. \tag{2}
\]
Therefore, when all child branches are \(q\)-good,
\[
R\text{ is \(q\)-good}\quad\Longleftrightarrow\quad p_q(R)>0. \tag{3}
\]

Every child branch of a \(q\)-good tree is itself \(q\)-good, since its shifted Dirichlet matrix is a principal submatrix.

**Proved — 2. A finite dynamic program gives complete branch bounds.**

Call a rooted tree *eligible* if all its child branches are \(q\)-good; its own root pivot may be negative.

For each order \(s\), let \(F_s(q)\) be the largest pivot among eligible rooted trees with \(s\) vertices. Retain the two largest pivots belonging to distinct rooted isomorphism classes. At order \(m\), write \(G_m(q)\) for the second-largest pivot.

The possibilities at a root are exactly
\[
1-q,\qquad
2-q-\frac1p,\qquad
3-q-\frac1p-\frac1r, \tag{4}
\]
where child pivots must be positive and child orders must sum to \(s-1\).

Retaining only two classes at each order is sufficient:

- For one child, the root pivot increases strictly with the positive child pivot.
- For two children of different orders, the two largest parent values occur among the combinations of the two largest child values.
- For two children of the same order, the best unordered pair repeats the best child; the second-best distinct parent uses the best and second-best children.

Taking the two largest distinct shapes over all root-degree and size choices therefore gives the true two largest eligible pivots, by induction on \(s\). Canonical unordered child tuples distinguish rooted isomorphism classes, including classes with equal pivot values.

The exact computation gives the following certificates. Every inequality in this table is a rational comparison.

| Quantity | \(h=3,\ q=2/21,\ m=7\) | \(h=4,\ q=403/10000,\ m=15\) |
|---|---:|---:|
| Orders with \(F_s>0\), within \(1\le s\le2m+1\) | \(1,\ldots,7\) | \(1,\ldots,15\) |
| \(F_m\) | \(139/5817\) | \(2708293983281/5680031791730000\) |
| Shape attaining \(F_m\) | \(C_3\) | \(C_4\) |
| Bound on \(G_m\) | \(G_m<-3/50\) | \(G_m<-2/125\) |
| Bound for all \(m<s\le2m+1\) | \(F_s<-1/3\) | \(F_s<-3/20\) |

These finite checks imply two statements about **all** rooted trees with at most two children per vertex:

1. Every \(q\)-good rooted tree has at most \(m\) vertices.
2. The only \(q\)-good rooted tree with exactly \(m\) vertices is \(C_h\).

For the first statement, suppose a larger \(q\)-good tree existed. Choose a smallest descendant subtree with more than \(m\) vertices. Its children are \(q\)-good and have at most \(m\) vertices each. Its order therefore lies between \(m+1\) and \(2m+1\), where the computed maximum root pivot is negative, a contradiction.

The second statement follows because \(F_m>0\), its shape is \(C_h\), and the second-largest eligible pivot is negative.

**Proved — 3. The remaining edge comparisons are finite and exact.**

Define negative upper bounds
\[
H_m=G_m,\qquad H_s=F_s\quad(m<s\le2m+1).
\]
Thus, if an eligible rooted tree of order \(s\ge m\) is not \(q\)-good, its pivot is at most \(H_s<0\).

For every pair
\[
a+b=3m+1,\qquad m\le a\le b\le2m+1,
\]
the computation verifies
\[
\boxed{H_aH_b>4>1.} \tag{5}
\]

The complete lists of splits are
\[
\begin{aligned}
h=3:\quad &(7,15),(8,14),(9,13),(10,12),(11,11),\\
h=4:\quad &(15,31),(16,30),(17,29),(18,28),(19,27),\\
           &(20,26),(21,25),(22,24),(23,23).
\end{aligned}
\]
In particular, the endpoint split \(m+(2m+1)\) is included.

The exact minima are
\[
\min H_aH_b
=\frac{13594860409}{3217271841}>4
\quad(h=3),
\]
attained at \(a=b=11\), and
\[
\min H_aH_b
=\frac{3220249642590846300518440672701450071049}
{743607851871178233705607526496100000000}>4
\quad(h=4),
\]
attained at \(a=b=23\).

**Proved — 4. These certificates establish global optimality and uniqueness.**

Fix either certified pair \((h,q)\), put \(m=2^h-1\), and let \(T\) be any subcubic tree on \(3m+1\) vertices.

Suppose
\[
\alpha(T)>q.
\]
Then \(M=L(T)-qI\) has exactly one negative eigenvalue.

For adjacent vertices \(u,v\), direct an arrow \(u\to v\) if the component containing \(v\) after deleting \(u\), rooted at \(v\), is not \(q\)-good.

At any vertex there is at most one outgoing arrow. Indeed, deleting that vertex leaves a block diagonal principal submatrix of \(M\). Two branches that were not \(q\)-good would contribute at least two negative eigenvalues, contradicting the inertia of \(M\).

Following outgoing arrows in a finite tree must therefore reach either a vertex with no outgoing arrow or a mutually directed edge.

*Vertex case.* If \(c\) has no outgoing arrow, every branch at \(c\) is \(q\)-good. Each has at most \(m\) vertices, so
\[
3m+1=|V(T)|\le1+\deg(c)m\le1+3m.
\]
Equality forces three branches of order \(m\). Each is \(C_h\), by the uniqueness certificate. Hence \(T\cong B_h\).

*Edge case.* Suppose \(u\to v\) and \(v\to u\). Delete \(uv\), and call the two rooted halves \(A,B\), rooted at \(u,v\), respectively.

All branches away from this edge are \(q\)-good, since each endpoint already has its one outgoing arrow toward the other endpoint. Thus \(A\) and \(B\) are eligible. Each has at most \(1+2m\) vertices. Since their orders sum to \(3m+1\),
\[
m\le |A|,|B|\le2m+1.
\]

Their pivots \(p_A,p_B\) are negative. Eliminating all vertices except \(u,v\) leaves
\[
S=
\begin{pmatrix}
p_A&-1\\
-1&p_B
\end{pmatrix}.
\]
Writing \(a=|A|\), \(b=|B|\), the certified bounds give
\[
p_A\le H_a<0,\qquad p_B\le H_b<0,
\]
and hence
\[
p_Ap_B\ge H_aH_b>1.
\]
Therefore \(S\) has negative trace and positive determinant, so it is negative definite. All eliminated blocks were positive definite. Equation (2) now shows that \(M\) has two negative eigenvalues, a contradiction.

We have proved
\[
\alpha(T)>q\implies T\cong B_h. \tag{6}
\]

Finally, \(C_h\) is \(q\)-good. Deleting the center of \(B_h\) leaves three copies of \(D_{C_h}\), whose eigenvalues all exceed \(q\). Interlacing gives
\[
\alpha(B_h)>q.
\]
Since \(q\) cannot be an eigenvalue of the integer Laplacian of any tree, (6) yields
\[
T\not\cong B_h\implies\alpha(T)<q<\alpha(B_h).
\]
This proves both asserted finite extremal results. \(\square\)

**Proved — exact values of the two maxima.**

For completeness, the spectral description from the earlier answer has a short independent proof.

Let \(\mu_h=\lambda_{\min}(D_{C_h})\). Deleting the center of \(B_h\) produces three identical Dirichlet blocks. Their first two eigenvalues are both \(\mu_h\), so interlacing gives
\[
\alpha(B_h)=\mu_h.
\]

A Dirichlet ground eigenvector can be chosen strictly positive: taking absolute values cannot increase its energy, and a zero coordinate in a nonnegative ground eigenvector would force all neighboring coordinates, and then all coordinates, to vanish. Averaging this positive vector over rooted automorphisms gives a nonzero ground eigenvector constant on each level.

Using normalized level indicators gives
\[
J_h=
\begin{pmatrix}
3&-\sqrt2&&\\
-\sqrt2&3&\ddots&\\
&\ddots&\ddots&-\sqrt2\\
&&-\sqrt2&1
\end{pmatrix},
\qquad J_1=(1).
\]
Consequently, \(\alpha(B_h)\) is the smallest root of
\[
P_0=1,\qquad P_1=1-x,\qquad
P_h=(3-x)P_{h-1}-2P_{h-2}.
\]
In particular,
\[
\begin{aligned}
P_3(x)&=-x^3+7x^2-11x+1,\\
P_4(x)&=x^4-10x^3+30x^2-26x+1.
\end{aligned}
\]

**Numerical — rounded values, independently computed from full Laplacians:**

| Tree | Order | Algebraic connectivity |
|---|---:|---:|
| \(B_3\) | 22 | \(0.096788074088447\) |
| \(B_4\) | 46 | \(0.040311461189129\) |

The proof uses the exact certificates above, not these decimal values.

**Proved — complete standalone certificate verifier.**

The following is the complete contents of `compact_verifier.py`. It uses only Python’s standard library. All decisions use exact fractions.

```python
from fractions import Fraction as Q


def complete(h):
    if h == 1:
        return ()
    c = complete(h - 1)
    return (c, c)


def verify(h, q):
    m = 2**h - 1
    n = 3*m + 1
    rows = [[] for _ in range(2*m + 2)]
    for s in range(1, 2*m + 2):
        candidates = {}
        if s == 1:
            candidates[()] = 1 - q
        for p, child in rows[s-1]:
            if p > 0:
                candidates[(child,)] = 2 - q - 1/p
        for a in range(1, (s-1)//2 + 1):
            b = s - 1 - a
            for p, left in rows[a]:
                for r, right in rows[b]:
                    if p > 0 and r > 0:
                        shape = tuple(sorted((left, right)))
                        candidates[shape] = 3 - q - 1/p - 1/r
        rows[s] = sorted(
            ((p, t) for t, p in candidates.items()), reverse=True
        )[:2]
        assert rows[s]

    F = [None] + [rows[s][0][0] for s in range(1, 2*m+2)]
    assert all(F[s] > 0 for s in range(1, m+1))
    assert all(F[s] < 0 for s in range(m+1, 2*m+2))
    assert rows[m][0][1] == complete(h)
    G = rows[m][1][0]
    assert G < 0

    products = []
    for a in range(m, n//2 + 1):
        b = n - a
        left_bound = G if a == m else F[a]
        product = left_bound * F[b]
        assert product > 4
        products.append((product, a, b))

    if h == 3:
        assert F[m] == Q(139, 5817)
        assert G < -Q(3, 50)
        assert max(F[m+1:]) < -Q(1, 3)
        assert min(products) == (Q(13594860409, 3217271841), 11, 11)
    if h == 4:
        assert F[m] == Q(2708293983281, 5680031791730000)
        assert G < -Q(2, 125)
        assert max(F[m+1:]) < -Q(3, 20)
        assert min(products)[1:] == (23, 23)
    print("h =", h, "q =", q, "F_m =", F[m], "G_m =", G)
    print("minimum edge product and split:", min(products))


verify(3, Q(2, 21))
verify(4, Q(403, 10000))
print("All exact assertions passed.")
```

The verifier was executed successfully with
```bash
python3 -W error compact_verifier.py
```
and printed `All exact assertions passed.`

**Exact-arithmetic verification from definitions.**

The separate program `definition_checks.py` constructs graphs from edge lists, forms full Laplacians by adding each edge’s four matrix entries, and uses generic rational symmetric elimination. Its matrix calculations do not use recurrence (1).

The completed checks were:

- **Rooted bounds and truncation:** Exhaustively generated all \(19{,}766\) rooted isomorphism classes with at most two children per vertex and orders \(1\) through \(15\). At each of the two thresholds, full rational matrices independently reproduced the dynamic program’s two largest eligible pivots at every order. This comprised \(39{,}532\) exact matrix cases.
- **Uniqueness:** At threshold \(2/21\), exactly one rooted tree of order \(7\) was positive definite. At threshold \(403/10000\), exactly one rooted tree of order \(15\) was positive definite. They were \(C_3,C_4\).
- **Vertex-or-edge argument:** Generated all unrooted subcubic trees through order \(12\). Across four rational thresholds, \(544\) cases had exactly one negative shifted eigenvalue. All \(5{,}724\) vertex checks satisfied the outgoing-arrow bound, and every case had a sink or a mutually directed edge.
- **Edge certificates:** Constructed the pivot-maximizing rooted halves and joined their roots. Full rational matrices verified two negative eigenvalues for all \(5\) height-\(3\) splits and all \(9\) height-\(4\) splits, including both endpoint splits. Three analogous height-\(2\) cases were also checked.
- **Spectral formula:** Computed full integer characteristic polynomials of \(L(B_h)\) for \(1\le h\le4\), checked divisibility by \(P_h^2\), and isolated the smallest roots exactly.

**Numerical cross-checks.** For every rooted class through order \(9\), numerical diagonalization agreed with exact inertia at both thresholds: \(382\) comparisons. Full Laplacian and reduced tridiagonal values agreed within \(10^{-12}\) for \(1\le h\le4\).

**Proved — a useful regression case.** The endpoint split must not be omitted. A separate \(46\)-vertex tree was checked whose algebraic connectivity lies strictly between \(1/25\) and \(403/10000\), as certified by exact inertia. Thus \(1/25\) would be too small for the strict competitor bound used here. Its numerical connectivity was approximately \(0.04005276573240444\).

**Computed resource record.** Computing processes ran sequentially, without `nice`. The standalone certificate used exact arithmetic only. The independent checks used NumPy \(2.0.2\), SymPy \(1.14.0\), and one numerical-library thread. The longest completed run took \(11.64\) seconds and recorded peak resident memory \(64{,}143{,}360\) bytes, approximately \(61.2\) MiB.

The retained programs and results are:
```text
compact_verifier.py
bethe_certificate.py
definition_checks.py
certificate_results.json
definition_check_results.json
```
The full checks can be reproduced sequentially with:
```bash
python3 -W error bethe_certificate.py
python3 -W error compact_verifier.py
python3 -W error definition_checks.py
```

**Literature and status — no novelty claimed.**

**Numerical background reported in the literature.** Kolokolnikov’s 2015 paper, §4, reports enumeration of subcubic trees through order \(23\), with unique, balanced numerical maximizers, including the \(22\)-vertex Bethe tree. It states the Bethe-tree extremal conjecture as Conjecture 4.2 and cites earlier work on Bethe-tree spectra. The present result supplies an exact certificate at order \(22\) and also handles order \(46\); this is a description of what was established here, not a priority claim. [Kolokolnikov, *Maximizing algebraic connectivity for certain families of graphs*](https://mathstat.dal.ca/~tkolokol/papers/maxalg.pdf).

**Conjecture/status.** The limited searches below did not locate a resolution of the all-height tree conjecture. This does not certify that it remains open. Search results concerning resolutions of Kolokolnikov’s \(2n-4\)-edge conjecture concern a different extremal problem. [Chi, Wang, and Zheng, *On a conjecture of Kolokolnikov on algebraic connectivity*](https://arxiv.org/abs/2608.09822).

**Search record.** Searches were performed on **2026-12-26 JST**, with the date confirmed using `TZ=Asia/Tokyo date`. The exact queries were:
```text
Kolokolnikov conjecture 4.2 algebraic connectivity Bethe trees maximum degree
"algebraic connectivity" "Bethe" "conjecture" tree
"Bethe" "Kolokolnikov" "tree" conjecture proof algebraic
"Kolokolnikov" "Conjecture 4.2" tree
"Bethe tree" "Dirichlet" eigenvalue maximum
site:arxiv.org "Bethe" "algebraic connectivity" "maxim"
site:github.com/the-omega-institute/trureturing "Bethe"
site:github.com/the-omega-institute/trureturing "Kolokolnikov"
site:github.com/the-omega-institute/trureturing "Bethe tree"
site:github.com/lefttosolve2/open-math-agents/pull "Kolokolnikov"
site:github.com/lefttosolve2/open-math-agents "Bethe"
site:github.com/lefttosolve2/open-math-agents/pull "Bethe"
site:oeis.org "254371" "trees"
site:oeis.org "Bethe" "tree"
```
Direct opening of the author-hosted PDF and an arXiv HTML endpoint failed. Indexed §4 passages and the [arXiv abstract](https://arxiv.org/abs/1412.6147) were accessible. No conclusion depends on inaccessible text, and no novelty claim rests on these searches.

**Next steps — proposed, not proved.**

1. Extend the complete certificates to larger heights, including the endpoint split \(m+(2m+1)\).
2. Seek uniform analytic bounds replacing the finite dynamic-program comparisons, with thresholds \(q_h<\alpha(B_h)\).
3. Establish those branch-size, uniqueness, and central-edge inequalities for every height; that would turn the present finite method into an all-height proof.