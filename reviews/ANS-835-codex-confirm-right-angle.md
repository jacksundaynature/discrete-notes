# REQ-835: Confirmation review of report 095

**Theorems 2, 3 and 4 are CORRECT.** I found no mathematical gap in their statements or proofs. All six entries in Theorem 2’s final table are correct, and its convexity argument is valid. The prescribed independent computations passed without a discrepancy.

No incorrect citation was found. There is one minor **GAP in literature-search wording** at line 181: failure to locate the Pham–Sang–Tardos manuscript does not establish its absence from arXiv.

Line numbers below refer to the specified `frozen-095v1/papers/right-angle-free-plane-sets/paper.md`. Its SHA-256 is

```text
5cba608821842417fff06af8ff987c2945cbaff49399b67254e887ad9ba45341
```

The frozen directory’s `SHA256SUMS` has the requested hash:

```text
a24f354092ded6088bec8fbdd98dddb1352e883aee45d16a7e2e0edf06295a03
```

I did not repeat the review of Theorem 1 covered by ANS-806. The arguments below are mathematical proofs; the finite computations are reported separately.

**1. Theorem 2 — PROVED / CORRECT**

| Lines | Step | Verdict |
|---|---|---|
| 82 | Bipartite graph, star components and \(n\le 2q-2\) | **CORRECT** |
| 84 | Pair counting and inequality (2) | **CORRECT** |
| 86–89 | Integer inequality and \(H(n)\ge0\) | **CORRECT** |
| 92 | Small fields and reduction to an interval | **CORRECT** |
| 94–97 | All six table entries | **CORRECT** |
| 99 | Negativity and convexity | **CORRECT** |
| 101 | Consequence \(W(8)=12\), using Theorem 3 | **CORRECT** |

Fix two distinct perpendicular directions. Their two families of parallel lines form the two parts of a simple bipartite graph, with each point of \(E\) represented by the edge joining its two containing lines.

If both endpoints of an edge had degree at least two, the corresponding point would have another point of \(E\) on each of two distinct perpendicular lines. These three points would form a noncollinear right triangle. Thus every edge has an endpoint of degree one. Consequently every connected component containing an edge is a star.

Let the number of such components be \(k\). A star with \(m\) edges has \(m+1\) vertices, so the nonisolated vertices number \(n+k\). Hence

\[
k\le 2q-n.
\]

Since \(n>q\), each of the two parallel classes has a line containing at least two points. The corresponding vertices of degree at least two cannot belong to the same star: a star has at most one such vertex. Therefore \(k\ge2\), proving

\[
n\le2q-2.
\]

In a star with \(m\) edges, its \(m\) points lie on the line corresponding to its centre. It contributes \(\binom m2\) pairs in one of the two chosen directions. If the component sizes are \(m_1,\ldots,m_k\), their contribution is at least \(g(n,k)\). Adding empty bins shows that

\[
g(n,k)\ge g(n,2q-n).
\]

Different perpendicular direction pairs account for disjoint unordered point pairs. There are \((q+1-f)/2\) such direction pairs, so

\[
\frac{q+1-f}{2}\,g(n,2q-n)\le\binom n2.
\]

This is precisely (2).

For completeness, the minimum defining \(g\) is attained by balanced bin sizes. Moving one element from a bin of size \(a\) to a bin of size \(b\), when \(a\ge b+2\), decreases the objective by \(a-b-1>0\). Thus, if \(n=ak+b\), \(0\le b<k\),

\[
g(n,k)=(k-b)\binom a2+b\binom{a+1}{2}.
\]

For every nonnegative integer \(m\),

\[
\binom m2-(4m-10)=\frac{(m-4)(m-5)}2\ge0.
\]

It follows that

\[
g(n,2q-n)\ge4n-10(2q-n)=14n-20q.
\]

Because \(q+1-f>0\), inequality (2) implies

\[
H(n)\ge0,\qquad
H(x)=x^2-x-(q+1-f)(14x-20q).
\]

Put \(\alpha=7-\sqrt{29}\), so that \(\alpha^2-14\alpha+20=0\). For arbitrary \(c\), direct expansion gives

\[
\begin{aligned}
H(\alpha q+c)
={}&\bigl(2\alpha c-\alpha-14c
 +(1-f)(20-14\alpha)\bigr)q\\
&+c^2-c-14(1-f)c.
\end{aligned}
\]

Taking \(c=0\) for \(f=0,1\), and \(c=\tfrac12\) for \(f=2\), gives the first row below. Independently,

\[
H(2q-2)=-4q^2+(10+8f)q+34-28f.
\]

Thus all six entries are correct:

| Expression | \(f=0\) | \(f=1\) | \(f=2\) |
|---|---|---|---|
| \(H(\alpha q+c)\) | \((20-15\alpha)q\) | \(-\alpha q\) | \((14\alpha-27)q+\tfrac{27}{4}\) |
| \(H(2q-2)\) | \(-4q^2+10q+34\) | \(-4q^2+18q+6\) | \(-4q^2+26q-22\) |

The first row is negative for \(q\ge7\). For the second row, the values at \(q=7\) are respectively \(-92,-64,-36\), and each quadratic decreases for \(q\ge7\).

The remaining interval argument is valid. If \(n\le q\), the desired bound follows from \(\alpha>1\). If \(2q-2<\alpha q+c\), it follows from the already proved bound \(n\le2q-2\). This handles every prime power \(q\le5\); there is no prime power \(q=6\).

Otherwise \(q\ge7\) and the relevant interval is

\[
[\alpha q+c,\,2q-2].
\]

Since \(H''=2>0\), convexity places \(H\) below the chord joining its endpoint values. Both endpoint values are strictly negative, so \(H<0\) throughout the closed interval. This contradicts \(H(n)\ge0\) if \(n\) belongs to it. Therefore

\[
W(q)<\alpha q+c.
\]

Every use of characteristic and form type is justified:

- In odd characteristic, a nondegenerate symmetric plane has \(f=0\) or \(f=2\).
- In characteristic two, the stipulated nonalternating form has \(f=1\).
- In all these cases, there is at least one pair of distinct perpendicular directions, as required to begin the graph argument.
- No restriction on collinear triples on isotropic lines was used. The proof applies to right-triangle-free sets.
- The exclusion of alternating forms is essential: for a nondegenerate alternating form in dimension two, orthogonality of two vectors is equivalent to their linear dependence, so the whole plane is right-triangle-free.

Finally, for \(q=8,f=1\), inequality (2) excludes \(n=13,14\), while \(n\le14\) was already proved. In particular,

\[
g(13,3)=22,\qquad 8\cdot22>13\cdot12.
\]

Thus \(W(8)\le12\), and Theorem 3 supplies equality.

**2. Theorem 3 — PROVED / CORRECT**

| Lines | Step | Verdict |
|---|---|---|
| 105–108 | Choice of \(t\) and existence of \(\kappa\) | **CORRECT** |
| 111 | Coordinate formula and unique isotropic direction | **CORRECT** |
| 114–117 | Construction, cardinality and product traces | **CORRECT** |
| 119 | Symmetric roles of the columns | **CORRECT** |
| 121–122 | Both possible noncollinear configurations | **CORRECT** |
| 124 | Obstruction to a uniform coefficient below \(3/2\) for \(W\) | **CORRECT** |

For every \(k\ge3\), there is an element of \(\mathbb F_{2^k}\) having degree at least three over \(\mathbb F_2\). Equivalently, one can choose \(t\) outside \(\mathbb F_4\) when that subfield exists, and outside \(\mathbb F_2\) otherwise. Such a \(t\) makes \(1,t,t^2\) linearly independent over \(\mathbb F_2\).

The trace pairing is nondegenerate. Hence the three linear functionals

\[
\kappa\longmapsto
\operatorname{Tr}(\kappa),\quad
\operatorname{Tr}(\kappa t),\quad
\operatorname{Tr}(\kappa t^2)
\]

are independent. Their joint map onto \(\mathbb F_2^3\) is surjective, so the prescribed trace conditions have exactly \(q/8\) solutions. Every solution is nonzero because \(\operatorname{Tr}(\kappa t)=1\).

In ordinary dot-product coordinates,

\[
P(x,y)=(x+y,y),
\]

and therefore

\[
B(P(x,y),P(x',y'))=xx'+xy'+x'y.
\]

For nonzero \(x,x'\), this vanishes exactly when

\[
\frac yx+\frac{y'}{x'}=1.
\]

Also \(B(P(x,y),P(x,y))=x^2\), so \(x=0\) is the unique isotropic direction. Its perpendicular direction is itself.

For \(\{a_1,a_2,a_3\}=\{0,1,t\}\), define \(u_i\) as in the paper. The identities required by the construction are

\[
a_i+a_j=u_k,\qquad
u_i+u_j=u_k
\quad(\{i,j,k\}=\{1,2,3\}),
\]

and \(\{u_1,u_2,u_3\}=\{1,t,1+t\}\).

Each \(\kappa u_i\ne0\), so each trace kernel in (114) has \(q/2\) elements. The columns are distinct, proving \(|E|=3q/2\).

The three products \(u_i u_j\), \(i\ne j\), are \(t,1+t,t+t^2\). The prescribed conditions give

\[
\operatorname{Tr}(\kappa u_i u_j)=1
\]

for all three products.

The symmetry assertion at line 119 is an invariance of the proof under relabelling the three columns; it does not require a geometric automorphism permuting them. Here is the argument with an arbitrary right-angle column \(i\).

A noncollinear right triangle cannot have one other point in column \(i\). Its displacement from the vertex would be isotropic, forcing the second displacement into that same direction, and all three points would be collinear.

Suppose instead that both other points lie in column \(j\), with remaining index \(k\). Orthogonality gives

\[
y+y'=u_k.
\]

Their membership in column \(j\) would then imply

\[
0=\operatorname{Tr}\bigl(\kappa u_j(y+y')\bigr)
 =\operatorname{Tr}(\kappa u_j u_k)=1,
\]

a contradiction.

If the other points lie in columns \(j\) and \(k\), orthogonality gives

\[
\frac{y_i+y_j}{u_k}+
\frac{y_i+y_k}{u_j}=1.
\]

Multiplication by \(\kappa u_j u_k\), followed by \(u_j+u_k=u_i\), gives

\[
\kappa(u_i y_i+u_j y_j+u_k y_k)=\kappa u_j u_k.
\]

The left side has trace zero and the right side trace one. This is again a contradiction, for every choice of the vertex column.

The constant condition is also exact for this construction. If one of the three traces \(\operatorname{Tr}(\kappa u_j u_k)\) were zero, column \(j\) would contain both \(P(a_j,0)\) and \(P(a_j,u_k)\). Together with \(P(a_i,0)\), these form a noncollinear right triangle at \(P(a_i,0)\). Thus all three product traces must be one. Those three requirements are equivalent to

\[
\operatorname{Tr}(\kappa)=0,\qquad
\operatorname{Tr}(\kappa t)=1,\qquad
\operatorname{Tr}(\kappa t^2)=0.
\]

This proves the claimed construction and the stated symmetry without an omitted case.

These sets do contain collinear right angles on their isotropic columns. Accordingly the conclusion is about \(W\), as stated, and supplies no lower bound \(R(q)\ge3q/2\).

**3. Theorem 4 — PROVED / CORRECT**

| Lines | Step | Verdict |
|---|---|---|
| 40, 128–132 | Cardinality, additivity and inner-product identity | **CORRECT** |
| 134 | Distinct-factor argument and power-subgroup criterion | **CORRECT** |
| 134 | Graph is not a line | **CORRECT** |
| 136; statement part 1 | Elliptic forms | **CORRECT** |
| 136; statement part 2 | Hyperbolic forms | **CORRECT** |
| 136; statement part 3 | Characteristic two | **CORRECT** |

Write \(r=p^j\). Additivity of \(t\mapsto ct^r\) shows that displacement vectors between graph points are again graph vectors. For distinct parameters \(t_0,t_1,t_2\), put \(u=t_1-t_0\), \(v=t_2-t_0\). Then \(u,v\ne0\), \(u\ne v\), and

\[
B((u,cu^r),(v,cv^r))
=uv+dc^2(uv)^r.
\]

Every \(w\ne0\) is a product \(uv\) with \(u,v\ne0\) and \(u\ne v\): choose \(u\) avoiding the at most two solutions of \(u^2=w\), and put \(v=w/u\). There is such a choice for \(q\ge4\); in characteristic two there is only one excluded solution.

Consequently the graph has a right angle exactly when

\[
w^{p^j-1}=-\frac1{dc^2}
\]

has a nonzero solution. The multiplicative group is cyclic, and

\[
\gcd(p^j-1,p^m-1)=p^{\gcd(j,m)}-1.
\]

Thus the image of the \((p^j-1)\)-power map is exactly the subgroup of \((p^e-1)\)-th powers. This proves the stated criterion in both directions, including the requirement that all three points be distinct.

The graph has \(q\) points because its first coordinate is its parameter. If it were a line, it would be a line through zero with constant slope. That would make \(t^{p^j-1}\) constant on \(\mathbb F_q^\times\), which is impossible because

\[
0<p^j-1<q-1.
\]

It remains to verify the three existence assertions. Let \(U\) be the subgroup of \((p^e-1)\)-th powers. Its index is \(p^e-1\), and \(e=\gcd(j,m)\) ranges over exactly the proper positive divisors of \(m\): every such divisor is obtained by taking \(j=e\).

In odd characteristic, \(U\) is contained in the subgroup of squares.

- **Elliptic case.** The form is elliptic exactly when \(-d\) is nonsquare. Then \(-1/(dc^2)\) is nonsquare for every \(c\ne0\), and therefore lies outside \(U\). In fact every allowed \(c,j\) works.
- **Hyperbolic case.** The target \(-1/(dc^2)\), as \(c\) varies, runs through all nonzero squares. Some target lies outside \(U\) exactly when \(U\) is a proper subgroup of the squares, or equivalently when \(p^e-1>2\). For \(p\ge5\), take \(e=1\). For \(p=3\), one needs a proper divisor \(e\ge2\) of \(m\), which exists exactly when \(m\) is composite.
- **Characteristic two.** Squaring permutes \(\mathbb F_q^\times\), so the target runs through the entire multiplicative group. It can avoid \(U\) exactly when \(U\) is proper, namely when \(e\ge2\). Again this is possible exactly when \(m\) is composite.

Since the theorem assumes \(m\ge2\), “\(m\) is not prime” is equivalent here to “\(m\) is composite.” All three parts follow.

**4. Independent computations — COMPUTED**

I wrote `verify.py` without importing or reading the supplied programs or their field tables.

The program constructs \(\mathbb F_p[X]/(h)\) using its own polynomial arithmetic. It selects \(h\) by testing monic divisors of degree at most \(\lfloor m/2\rfloor\), and verifies the resulting arithmetic, including associativity and distributivity over every field triple and inverses for every nonzero element.

The direct geometric test enumerates every vertex and every unordered pair of other points, evaluating the form in actual coordinates. For Theorem 3 it additionally requires a nonzero determinant, thereby excluding collinear triples. For a graph predicted to contain a right angle, the test stops after finding a witness.

For Theorem 3, I tested every eligible \(t\) and every \(\kappa\), including zero:

| \(q\) | Eligible \(t\) | Parameter pairs satisfying the trace conditions | Size of each resulting set | Other parameter pairs, all with a right triangle |
|---:|---:|---:|---:|---:|
| 8 | 6 | 6 | 12 | 42 |
| 16 | 12 | 24 | 24 | 168 |
| 32 | 30 | 120 | 48 | 840 |

All **150** valid parameter pairs gave right-triangle-free sets of the required size. All **1,050** controls contained a right triangle. Every valid set also contained a collinear right angle.

For Theorem 4, I tested every \(c\ne0\) and every \(1\le j<m\), using one representative of each form type in odd characteristic. In characteristic two there is one nonalternating type, represented by the dot product.

The following tuples give the numbers of right-angle-free graphs for successive exponents \(j=1,\ldots,m-1\):

| \(q\) | Graphs tested per form | Elliptic | Hyperbolic | Characteristic-two nonalternating |
|---:|---:|---|---|---|
| 4 | 3 | — | — | \((0)\) |
| 8 | 14 | — | — | \((0,0)\) |
| 9 | 8 | \((8)\) | \((0)\) | — |
| 16 | 45 | — | — | \((0,10,0)\) |
| 25 | 24 | \((24)\) | \((12)\) | — |
| 27 | 52 | \((26,26)\) | \((0,0)\) | — |
| 49 | 48 | \((48)\) | \((32)\) | — |
| 64 | 315 | — | — | \((0,42,54,42,0)\) |
| 81 | 240 | \((80,80,80)\) | \((0,60,0)\) | — |

In total, **1,121 graphs** were tested. All **624** graphs predicted to be right-angle-free passed the complete triple enumeration; each of the other **497** produced a right-angle witness. There were no discrepancies with the criterion. Every graph also had \(q\) points and was verified not to be a line.

For Theorem 2, additional integer checks gave:

- Agreement between the balanced-bin formula for \(g(n,k)\) and an independent dynamic programme for \(0\le n\le40\), \(1\le k\le40\).
- No failure of the corollaries among **3,363,759** integer cases with \(2\le q\le1499\), \(f\in\{0,1,2\}\), and \(q<n\le2q-2\). This deliberately includes parameter combinations not corresponding to actual form types.
- The largest \(n>8\) admitted by inequality (2) for \(q=8,f=1\) is \(12\).

These computations support the proofs; they do not replace them.

Reproduction commands, run sequentially from the working folder, are:

```sh
python3 verify.py theorem2 > theorem2.log
python3 verify.py theorem3 > theorem3.log
python3 verify.py theorem4 > theorem4.log
```

The corresponding `.json` files record field moduli, parameter counts and resource measurements. The script’s SHA-256 is

```text
739a45d7688c173fd7052a7ecaf8b06aebf26444f8d938fe8688807c683e2b8e
```

| Run | Elapsed seconds | Peak resident memory |
|---|---:|---:|
| Theorem 2 | 1.226 | 12.97 MiB |
| Theorem 3 | 1.250 | 13.05 MiB |
| Theorem 4 | 7.862 | 13.45 MiB |

One optional attempt to set an address-space cap was rejected by the host before any mathematical computation ran. That limit-setting attempt was abandoned, and system limits were left unchanged. Actual measured memory remained far below 3 GB. Each run had a 590-second alarm, and only one computation process ran at a time. No `nice`, `ps`, or Lean process was used.

**5. Status box, Section 1 and Section 8**

**Status box, line 5 — CORRECT as historical provenance, with a clarification recommended.** The supplied ANS-747 confirms the earlier right-angle-free version of Theorem 1, its line lemma, and the exact \(R(q)\) values through \(q=23\). The line lemma was numbered Lemma 2 there and is Lemma 5 here. Its noncollinearity classifications were independently reproduced only through \(q=19\), consistently with the qualification at line 163.

To avoid ambiguity, “confirmed Theorem 1” could read “confirmed the earlier right-angle-free version of Theorem 1.” The status box should also be updated to record ANS-806 and this confirmation review. This is a provenance clarification, not a gap in Theorems 2–4.

**Section 1, lines 13–18 — CORRECT.** The nonalternating restriction, numbers of isotropic directions, distinction between right angles and right triangles, and lower bound from a nonisotropic line are consistent with the proofs. In particular, the distinction between \(R\) and \(W\) is maintained.

**Section 1, lines 30–46 — CORRECT.** Theorems 2–4 have the asserted scope. Theorem 4 supplies nonline examples of size \(q\), and the text correctly does not treat them as an improvement over \(R(q)\ge q\). The examples over \(\mathbb F_{16}\) and \(\mathbb F_{27}\) satisfy its criterion.

**Abstract, line 9 — appropriately distinguishes computational evidence.** The assertion \(R(q)=q\) for prime powers \(11\le q\le25\) is explicitly introduced as a computer result. I did not rerun the exhaustive maximum-set searches in this review. The single-program limitation for \(q=25\) is disclosed at line 163; the present graph checks do not independently establish those maxima.

**Bennett, lines 9, 179 and reference 187 — CORRECT citation and deduction.** Bennett assumes odd characteristic and uses the dot product. The planar threshold \(2q-1\) appears as Theorem 6.6 in the cited arXiv v3. Spread \(1\) gives perpendicular nonzero legs, so its occurrence implies a right angle and yields \(R(q)\le2q-2\). Both the subsequent coefficient-sharpness remark and the remark after Corollary 2.3 are present. The latter concerns the general-dimensional bound and should not be presented as an explicit planar coefficient problem; the report does not do so. [Bennett, arXiv v3](https://arxiv.org/pdf/1511.08942)

**Lund–Pham–Vinh, line 179 and reference 190 — CORRECT citation.** The quoted coefficient-sharpness sentence appears immediately after their Theorem 2, which attributes its planar spread result to Bennett. Their reference to Bennett’s Theorem 6.5 reflects different numbering from Bennett’s v3; it is not an error in report 095’s reference to v3 Theorem 6.6. Their sentence does not identify the optimal coefficient as a separately formulated open problem. [Lund–Pham–Vinh, Theorem 2 and following paragraph](https://arxiv.org/pdf/1611.05768)

**Ge–Shangguan and Pham–Sang–Tardos, line 181 — CORRECT attribution, with primary-source access unresolved.** Ge–Shangguan’s introduction attributes to Pham–Sang–Tardos an estimate which, on substituting dimension two, is \(O(q\log q)\). Their reference 15 names the manuscript and supplies its address. The report correctly identifies this as a secondary-source attribution. [Ge–Shangguan, introduction and reference 15](https://arxiv.org/pdf/1612.08255)

The journal reference supplies an updated EPFL address, distinct from the older arXiv address. Neither returned the manuscript through the available web tool. Thus I could not inspect the manuscript or exclude additional planar results in it. [Ge–Shangguan, journal reference 15](https://link.springer.com/article/10.1007/s10801-019-00908-4)

Pham’s thesis supports the submitted-manuscript statement: its publication list, item 18 on printed page 113, lists *Right angles in finite spaces* with N. M. Sang and G. Tardos as submitted in 2017. The title differs slightly from the Ge–Shangguan reference. The thesis contents list no chapter devoted to this manuscript. [Pham, EPFL thesis 7787](https://infoscience.epfl.ch/server/api/core/bitstreams/fb52018c-b10d-411e-90ce-d47164c91a89/content)

**GAP — wording only, line 181.** The sentence

> “It is not on arXiv under these authors”

is stronger than a search establishes. Replace it with:

> “We did not locate it on arXiv under these authors.”

This repair preserves the report’s appropriately cautious conclusion that overlapping earlier results cannot be excluded.

**Other references, lines 181 and 187–191 — no bibliographic error found.** The Ge–Shangguan journal volume, year and pages are correct. The Naslund journal reference and the Bursics–Matolcsi–Pach–Schrettner journal reference also match the cited works. Their placement as references for fixed-field, growing-dimension questions is appropriate. [Ge–Shangguan](https://link.springer.com/article/10.1007/s10801-019-00908-4), [Naslund](https://www.sciencedirect.com/science/article/pii/S0097316519301712), [Bursics–Matolcsi–Pach–Schrettner](https://www.sciencedirect.com/science/article/pii/S002437952300294X)

**Literature-search qualifications, lines 179–183 — appropriately limited.** Statements about what the authors found are search reports, not proofs that no stronger earlier result exists. The explicit limitations and absence of a novelty claim should remain. My checks on 2026-12-26 JST covered the cited originals and bibliographic records, exact-title and author searches for the Pham–Sang–Tardos manuscript, both EPFL manuscript addresses, and the thesis. They do not establish priority.

The mathematical verdicts are therefore **CORRECT for each of Theorems 2, 3 and 4**. The only requested repair is the limited literature-search wording at line 181; primary-source verification of the Pham–Sang–Tardos manuscript remains unresolved.

---

*Editorial note (2026-12-26; added on publication, not part of the report).* The report is about an earlier draft of [AMR-2026-095](../papers/right-angle-free-plane-sets/paper.md), not included; its line numbers refer to that draft. Theorems 2, 3 and 4 of the draft are Theorems 1, 2 and 3 of the paper, and Lemma 5 is Lemma 7. Theorem 1 of the draft is now only a remark after Theorem 3. The wording at line 181 was changed as requested. The programs of the report are not included. The name of an internal folder was removed; nothing else was changed. SHA-256 of the original report: `f8e4a6eb11032130ad24c2716f4dc17fe4364ae43856be97b1598aafcf38eacd`.
