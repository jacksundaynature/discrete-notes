# ANS-890 (excerpt): exact hyperplane splitting in the plane

> *Editorial note (2026-12-26; added on publication, not part of the report).* These are the parts of the report that concern the question of Portal and Rubin; other candidates of the same report are left out. The programs `split1.py` and `split2.py` are Codex's and are not included. The text of the excerpt is otherwise unchanged. The report belongs to [AMR-2026-150](../papers/no-exact-pq-hyperplane-splitting/paper.md). SHA-256 of the complete report: `14561de5acd6bc11c58c61dd21d675b0a39df1abd5b9108d8955793d80923f3b`.

# Exact hyperplane splitting fails already for triples in the plane

**PROVED — Negative answer to the question following Theorem 1.3 of Portal and Rubin.** For every \(n\ge 3\), there are \(n\) pairwise disjoint finite point sets in the plane such that every three have a simultaneous bisecting line, yet every line bisects at most three sets. The minimum number of bisecting lines covering the family is exactly \(\lceil n/3\rceil\). Thus \(\beta=\alpha\) fails for the fixed parameters \(d=2,\ p=q=3,\ \alpha=1/2\). [Portal and Rubin, §5, p. 16](https://arxiv.org/pdf/2609.02180#page=16)

**COMPUTED —** Two independently written exact programs verified the construction for every \(3\le n\le9\). The proof below works for every \(n\). I make no novelty claim. The prior-work search had gaps, detailed in §2.

[...]

### C7. Exact splitting in the hyperplane \((p,q)\)-theorem

> However, it remains an intriguing question to determine if Theorem 1.3 can be established with \(\beta=\alpha\).

Lidor Portal and Natan Rubin, *Helly-Type Theorems for Splitting Point Sets*, §5, p. 16, referring to Theorem 1.3, p. 5. [Question](https://arxiv.org/pdf/2609.02180#page=16) · [Theorem](https://arxiv.org/pdf/2609.02180#page=5)

For \(0<\alpha\le1/2\), a hyperplane \(\alpha\)-splits a finite set \(P\) when each of its two **closed** half-spaces contains at least \(\alpha|P|\) points of \(P\). For \(p\ge q\ge d+1\), among every \(p\) members of a family of \(n\ge p\) finite point sets in \(\mathbb R^d\), some \(q\) must admit one simultaneous \(\alpha\)-splitting hyperplane. Can at most \(C(p,q,d)\) hyperplanes then \(\alpha\)-split the family, meaning that each member is split by at least one of them? The authors and researchers working on quantitative transversals would use an exact guarantee. A large lower bound for a single family would be too weak. The required obstruction grows without bound at fixed parameters. [Definitions, pp. 1 and 4](https://arxiv.org/pdf/2609.02180#page=4)

[...]

**C7 prior-work limits.** The source and a question index surfaced in the exact-splitting search. The index’s full page was inaccessible. Broader GitHub hits on splitting and Helly included an unrelated question on unbounded parallelepipeds. Searches for the paper identifier and for the authors with hyperplanes yielded no relevant settlement in the inspected results. A later web request was rate-limited. The search leaves open the possibility of an unindexed or recent answer. [Source paper](https://arxiv.org/abs/2609.02180) · [Question index](https://www.emergentmind.com/open-problems/exact-alpha-splitting-hyperplane-theorem)

[...]

## 3. C7 — Exact checks before proof

**COMPUTED.** I used integer coordinates throughout. The two programs independently generated the same family described in §4. The first generated points by traversing triples. The second generated each color separately using the combinatorial rank of each incident triple.

- `split1.py` checked every designated line against every set using both closed half-plane counts. It then took every pair of points of different colors, formed their line by integer determinants and counted all sets it bisected. It required every line bisecting three colors to be a designated triple line.
- `split2.py` independently sorted the values \(y-jx\) for each color to check the medians. It enumerated collinear triples by grouping slopes from each anchor modulo \(1\,000\,000\,007\), with a separate bucket for zero denominators modulo the prime. It resolved every collision by exact integer cross multiplication. It required exactly \(\binom n3\) collinear triples, all on designated lines. The modular grouping cannot discard an exact collinearity because all the integer \(x\)-coordinates are distinct and the test also groups every denominator divisible by the prime together.

| \(n\) | Points per set | Cross-color pairs checked by program 1 | Collinear triples found by program 2 |
|---:|---:|---:|---:|
| 3 | 1 | 3 | 1 |
| 4 | 3 | 54 | 4 |
| 5 | 7 | 490 | 10 |
| 6 | 11 | 1,815 | 20 |
| 7 | 15 | 4,725 | 35 |
| 8 | 21 | 12,348 | 56 |
| 9 | 29 | 30,276 | 84 |

The first program’s pair enumeration is exhaustive for lines bisecting at least two colors. The reason is the odd-cardinality observation proved below.

## 4. C7 — Complete counterexample

**PROVED.** For every integer \(n\ge3\), there is a family of \(n\) disjoint finite point sets in \(\mathbb R^2\) with the \((3,3,1/2)\)-property for lines whose minimum number of \(1/2\)-splitting lines is \(\lceil n/3\rceil\).

### 4.1. Assign one line to every triple

List the triples of \([n]=\{1,\ldots,n\}\) in lexicographic order as
\[
A_1,\ldots,A_t,\qquad t=\binom n3.
\]
Each color belongs to \(r=\binom{n-1}{2}\) triples. If \(r\) is even, append \(A_{t+i}=\{i\}\) for each \(i\in[n]\). Let \(J\) be the final list length. Each color now occurs an odd number \(m\) of times, with \(m=r\) for odd \(r\) and \(m=r+1\) for even \(r\).

For each label \(j\) use the line
\[
\ell_j:\quad y=jx+j^2.
\]
Order all incidences \((j,i)\), \(i\in A_j\), first by \(j\), then by \(i\). Write \(s(j,i)\) for the position in this list, starting at \(1\). Write \(h(j,i)\) for the number of earlier labels containing \(i\).

Put \(B=10(J+1)^2\). For each incidence put the point
\[
x_{ji}=(-1)^{h(j,i)}B^{s(j,i)},\qquad
p_{ji}=(x_{ji},\,jx_{ji}+j^2)
\]
in \(P_i\). The absolute \(x\)-coordinates are pairwise distinct, so the \(P_i\) are disjoint, each of size \(m\).

### 4.2. Every designated line bisects its assigned colors

Fix \(i\) and list its incident labels as \(j_0<\cdots<j_{m-1}\). Write \(x_a=x_{j_a i}\). At the point of label \(j_a\), the signed vertical displacement from \(\ell_{j_b}\) is
\[
j_ax_a+j_a^2-j_bx_a-j_b^2=(j_a-j_b)(x_a+j_a+j_b).
\]
As \(|x_a|\ge B>2J\), the sign of the second factor is \((-1)^a\). Thus the displacement has sign \(-(-1)^a\) for \(a<b\), zero for \(a=b\) and \((-1)^a\) for \(a>b\).

The \(m-1\) nonzero signs balance. Indeed, \(\sum_{a=0}^{m-1}(-1)^a=1\), and their signed sum is
\[
1-(-1)^b-2\sum_{a=0}^{b-1}(-1)^a=0.
\]
Hence each open side contains exactly \((m-1)/2\) points of \(P_i\), with one more point on the line. Both closed sides contain \((m+1)/2\) points. In particular, every triple has a simultaneous bisector.

### 4.3. There are no unintended collinear triples

A point assigned to \(\ell_j\) cannot lie on \(\ell_h\) for \(h\ne j\). Their intersection has \(x=-(j+h)\), whereas every constructed point has \(|x|>2J\). Consequently if two of three collinear points have the same label, the third has that label as well.

Suppose now that three points have distinct labels \(a_1,a_2,a_3\), ordered by increasing absolute \(x\)-coordinate. Write \(X_i=|x_i|\) and \(y_i=a_ix_i+a_i^2\). Then \(X_2\ge B X_1\), \(X_3\ge B X_2\), and \(X_1\ge B\). The collinearity determinant is
\[
D=x_1(y_2-y_3)+x_2(y_3-y_1)+x_3(y_1-y_2).
\]
Its \(x_2x_3\) term is \((a_3-a_2)x_2x_3\), of magnitude at least \(X_2X_3\). The two other quadratic terms together have magnitude at most \(2JX_1X_3\), and the three linear terms together have magnitude at most \(3J^2 X_3\). Their combined magnitude divided by \(X_2X_3\) is at most
\[
2J\frac{X_1}{X_2}+\frac{3J^2}{X_2}
\le \frac{2J+3J^2}{B}<1.
\]
Thus \(D\ne0\). Every collinear triple lies on one designated line. Each such line contains at most three constructed points, so no line contains four.

### 4.4. The required number of lines

If a line misses an odd set of \(m\) points, the two closed half-plane counts sum to \(m\). They cannot both be at least \((m+1)/2\). Every bisector of \(P_i\) therefore contains a point of \(P_i\).

The point sets are disjoint and no line contains four constructed points. It follows that a line bisects at most three sets. Any splitting family needs at least \(\lceil n/3\rceil\) lines. Conversely, partition the colors into triples and at most one smaller group. Extend a smaller group to a triple using other colors, then take the designated line of each triple. This uses \(\lceil n/3\rceil\) lines and covers every color.

Taking \(n>3C\) contradicts any proposed constant \(C\) at the fixed parameters \((p,q,d,\alpha)=(3,3,2,1/2)\). This answers the question in §5 negatively even if one allows \(C\) to depend on \(\alpha\). \(\square\)
