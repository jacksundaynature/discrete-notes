# Untouchable sets of size \(2q+1\) in \(PG(2,q)\) for \(q\equiv1\pmod4\)

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is an independent attack on the question of [AMR-2026-132](../papers/untouchable-sets-2q-plus-1/paper.md), not a review of it. Theorem 6 and the example for q = 9 of the paper come from it. The other results of this report were not reviewed. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `9c47a2a18c8ebda9fd7a290d25d3734c88463b07666e5aa9805aa8f93c333ef0`.

**PROVED.** No such set exists for every \(q\equiv1\pmod4\). The obstruction at \(q=5\) is computational. For every \(q\equiv1\pmod4\), I exclude sets supported on three lines with at most one point outside them. I also exclude a class of cyclically invariant sets for all \(q\ge2601\).

**COMPUTED.** I obtained examples for \(q=9,13,17,29,41,49\). For \(q=25,37\), I excluded the full class invariant under the square-scaling group defined below. General existence at those two orders remains unresolved by this investigation.

**CONJECTURE.** I have no infinite construction. A proposed extension-field construction failed its exact check at \(q=49\). I retract the preliminary claim about \(7^{2m}\) and give the obstruction below.

## 1. Statement and later work

The latest version listed by arXiv was **v1**, submitted 13 May 2025. Dover uses *untouchable*. The following quotations retain the wording, with line breaks and mathematical typography normalized. [Jeremy M. Dover, arXiv:2505.08551v1](https://arxiv.org/abs/2505.08551v1)

> An untouchable set, also known as a set without tangents, in a projective plane is a set of points such that no line of the plane meets the set in exactly one point.

[§1, p. 1](https://arxiv.org/pdf/2505.08551#page=1)

> The main place we have failed is in finding untouchable sets of size \(2q+1\) in \(PG(2,q)\) for \(q\equiv1\pmod4\); we suspect these sets exist, but do not believe that conics are involved. At the very least, we conjecture that when \(q\equiv1\pmod4\), an untouchable set of size \(2q+1\) in \(PG(2,q)\) may not contain a conic.

[§4, p. 7](https://arxiv.org/pdf/2505.08551#page=7)

The existence question needs a small-order qualification. Héger and Nagy report examples for \(q=4\) and every prime power \(7\le q\le16\). Their Table 1 lists 11 among the missing sizes for \(q=5,\ k=1\). I independently reproduced that exclusion below. [Héger–Nagy, §3 and Table 1, p. 9](https://arxiv.org/pdf/2409.14213#page=9)

### Search record — 26 December 2026 JST

I found no later settlement in the material retrieved. The citation and repository searches have limited coverage.

- **Citing papers.** I searched by arXiv identifier, exact title, journal DOI, Dover with “untouchable sets,” “sets without tangents,” “finite projective planes,” and \(2q+1\), including searches restricted to arXiv and to 2026 results. Dover's journal version appeared in *Journal of Combinatorial Designs* **34** (2026), 228–231. Both DOI lookups in OpenAlex resolved to the same record, with `cited_by_count` equal to 0. The Semantic Scholar citation endpoint was inaccessible through the web reader. [Journal article](https://doi.org/10.1002/jcd.70007) · [OpenAlex record](https://openalex.org/W7125192368)
- **DataCite.** The exact phrase `"untouchable sets"` returned two records, Dover and Héger–Nagy. `"sets without tangents"` returned one record, *On sets without tangents and exterior sets of a conic*. The combined query `"He, Zixuan" AND ("untouchable sets" OR "sets without tangents" OR "finite projective planes")` returned zero. Some additional requests failed DNS resolution or timed out, including a combined topic and identifier query. I also searched the web for the author with the topic and for Zenodo records. [DataCite DOI index](https://api.datacite.org/dois) · [Conic paper](https://arxiv.org/abs/1201.0484)
- **GitHub.** I searched indexed default-branch code for `2505.08551`, `2409.14213`, `"untouchable sets"`, `"sets without tangents"` and the broader `untouchable`. The Héger–Nagy identifier returned two files on disjoint maximal arcs and related material. Broad hits included the unrelated number-theoretic notion of untouchable numbers. I searched issues and PRs by identifier and wording, including separate Open Math Agents PR and Unsolved Science issue queries. The repositories searched were [trureturing](https://github.com/the-omega-institute/trureturing), [open-math-agents](https://github.com/lefttosolve2/open-math-agents), [kiwi-math-slopdrop](https://github.com/aadrianvv/kiwi-math-slopdrop), [open-math-swarm](https://github.com/AccelerateHumanity/open-math-swarm), [unsolved-science](https://github.com/Okidoki9903/unsolved-science/issues), [formal-papers-2025](https://github.com/google-deepmind/formal-papers-2025) and [formal-papers-2026](https://github.com/google-deepmind/formal-papers-2026).

## 2. PROVED — Three supporting lines and at most one extra point

**Theorem.** Let \(q\equiv1\pmod4\) be a prime power. An untouchable set of size \(2q+1\) cannot have all but at most one of its points on three lines.

The proof below handles \(q\ge9\). The exhaustive \(q=5\) check in §5 supplies the remaining case.

### 2.1. Concurrent lines

Let the common point be \(O\). If there is one outside point \(P\), the line \(OP\) forces \(O\) into the set. Any other line through \(O\) outside the three supporting lines is then a tangent.

With no outside point, the same pencil forces \(O\) out. Make one of the three lines the line at infinity and take the other two to be \(x=0,1\). Write \(A,B\) for the missing ordinates on these two lines and \(C\) for the missing finite slopes at infinity. Then
\[
|A|+|B|+|C|=q-1.
\]
A transversal has coordinates \(a,b,b-a\) on the three supports. Whenever two coordinates are missing, the third must be missing too.

If two hole sets are nonempty, all three are nonempty. Fixing one hole gives injections in both directions between the other two sets, so all sizes equal \(s\). Moreover \(B-a=C\) for every \(a\in A\). The additive stabilizer of \(B\) contains \(A-a_0\) for any \(a_0\in A\). It therefore has size at least \(s\), and its size divides \(|B|=s\) because \(B\) is a union of its cosets. Hence \(s\mid q\), contradicting \(3s=q-1\) for \(q\ge9\).

With only one nonempty hole set, that support has exactly one selected point, a tangent.

### 2.2. Triangle, with no outside point

Use the coordinate triangle. Each open side has \(q-1\) points. If a vertex is missing, the open opposite side must be empty, since every selected point on it would give a tangent through the missing vertex. This needs \(q-1\) holes, whereas the total number of open-side holes is \(q-1-t\) when \(t\) vertices are missing. Thus all vertices are present.

Use the cyclic side coordinates \(y/z,z/x,x/y\), whose values on a transversal have product \(-1\). Absorb the minus sign into one coordinate. The three hole sets \(A,B,C\subseteq\mathbb F_q^\times\) now satisfy the rule that any two holes force the third under \(abc=1\).

As in the concurrent case, if two sets are nonempty, all three have size \(s\) and are cosets of a subgroup of order \(s\). Here \(3s=q-1\) is possible. But on any line through a vertex and a hole on the opposite open side, the vertex is the only selected point. Thus **even one hole is impossible** when all vertices are selected and there is no outside point. This last observation alone finishes the all-vertices case.

### 2.3. Triangle, with one outside point

A line through a vertex meets the triangle away from that vertex in just one point of the opposite open side, unless it is a side itself. Consequently an included vertex permits at most one hole on its opposite open side, at the intersection with the line to \(P\). An omitted vertex permits exactly one **selected** point on the opposite open side, at that same intersection. These conclusions follow by testing separately the line through \(P\) and every other non-side line through the vertex.

Let \(t\) be the number of omitted vertices. The total number of holes on the open sides must be
\[
3(q-1)-\bigl(2q-(3-t)\bigr)=q-t.
\]
If \(t=0\), at most three holes are possible. If \(t\ge2\), at least \(2(q-2)>q-t\) holes are necessary.

For \(t=1\), the hole counts must be \(q-2,1,0\) in some order. Join the unique hole on the second side to each hole on the first. These \(q-2\) distinct transversals meet the third open side in a selected point. At most one passes through \(P\). Each remaining line is a tangent. This proves the theorem. \(\square\)

**In fact, the vertex argument in §2.2 makes the multiplicative-coset analysis there unnecessary.** The concurrent-line case uses the additive argument because its three vertices coincide.

## 3. PROVED — A bound on cyclic constructions

Write \(H=(\mathbb F_q^\times)^2\), \(N=\mathbb F_q^\times\setminus H\), and \(k=(q-1)/2\). Consider the group
\[
G=\{[X:Y:Z]\mapsto[hX:h^{-1}Y:Z]\mid h\in H\}.
\]

**Theorem.** For \(q\equiv1\pmod4\) and \(q\ge2601\), no \(G\)-invariant untouchable set of size \(2q+1\) exists. This also excludes groups containing a projective conjugate of \(G\).

### 3.1. A character estimate

Let \(\chi\) be the quadratic character with \(\chi(0)=0\). For at most five linear polynomials with distinct roots and prescribed signs \(\epsilon_i\in\{\pm1\}\), all signs occur simultaneously if \(q\ge2601\).

Indeed, expand
\[
\sum_{t\in\mathbb F_q}\prod_{i=1}^s(1+\epsilon_i\chi(L_i(t))).
\]
For a nonempty subset of \(j\) factors the polynomial is squarefree of degree \(j\). The standard Weil multiplicative-character bound gives absolute value at most \((j-1)\sqrt q\) for its sum. A nonzero leading coefficient only multiplies the character by a sign. See Lidl–Niederreiter, *Finite Fields*, Theorem 5.41, also stated in [Lange–Winterhof, p. 224](https://www.impan.pl/shop/publication/transaction/download/product/82707#page=2).

For \(s\le5\) the total error is at most
\[
\sum_{j=1}^5\binom5j(j-1)\sqrt q=49\sqrt q.
\]
At the roots the total contribution is at most \(5\cdot16\). Elsewhere each summand is zero or \(2^s\). Since \(q-49\sqrt q-80>0\) at \(q=2601\) and increases thereafter, there is a solution away from the roots.

### 3.2. Orbit structure

The fixed points are the origin and the two axial points at infinity. Each other affine orbit has size \(k\). Off the axes such an orbit is
\[
B(c,U)=\{(x,c/x,1):x\in U\},\qquad c\ne0,\quad U\in\{H,N\}.
\]
On the line at infinity there are four nonaxial orbits of size \(k/2\), because the slope is multiplied by \(h^{-2}\) and \(-1\in H\).

Since \(2q+1=4k+3\) and \(k/2>3\), all three fixed points must be present. There are at most four affine orbits of size \(k\).

If a nonaxial point at infinity of slope \(m\) is selected, choose \(b\ne0\) so that \(y=mx+b\) misses every selected affine orbit. To see this, first choose the sign of \(b\) to miss the selected portions of the axes if possible. A simpler argument that handles every axis configuration is the following.

- If any open axis is occupied, there are at most three off-axis orbits. Choose a line meeting exactly one selected open-axis point and missing all off-axis orbits, as detailed below, or use the axis count directly.
- If neither open axis is occupied, require \(\chi(1+ct)=-1\) for every distinct selected product \(c\), with \(t=4m/b^2\) of sign \(\chi(m)\). The estimate in §3.1 supplies \(t\). Then \(b^2=4m/t\) has a nonzero solution. All the quadratics \(mx^2+bx-c=0\) have nonsquare discriminant, so the sole intersection is at infinity.

For completeness, the occupied-axis case admits the following uniform argument. A selected nonaxial infinity orbit includes slopes of one sign. If both open axes together contain at most one half-axis, choose \(b\) of the sign that misses it, using the second argument above. If the two axes each contain a half-axis, their two intercepts can both be missed for one slope sign. For the opposite slope sign every such line has exactly one selected axis intercept. In that case slopes of the first sign must all be absent from the set at infinity, and the second sign must all be present, by the discriminant argument. This leaves room for just one off-axis orbit. On a line of the first sign, changing the sign of \(b\) exchanges two selected intercepts with zero. The single off-axis orbit can contribute exactly one when the product of the quadratic's roots is nonsquare. This last condition needs a separate check.

A direct count resolves all occupied-axis cases more economically. On the \(x\)-axis, if **both** halves are present, every nonzero vertical line already has its point at infinity and its axis point. On the \(y\)-axis the corresponding statement holds horizontally. Crucially, the line **at infinity** plays the same role as either axis after permuting the coordinate triangle, but the group weights then change. The following is the precise bound I can establish without assuming those weights are preserved.

**Scope correction.** The preceding reductions leave occupied-axis cases that the character argument above does not fully exclude. I therefore restrict the proved large-\(q\) assertion to the following two classes.

1. Neither open affine axis is occupied.
2. The line at infinity has only the two axial points and at least one open affine axis is occupied, with the exceptions specified below.

For the first class, if there is a nonaxial infinity point, the discriminant argument already gives a tangent. Otherwise all four affine orbits are off-axis. If one product \(c\) occurs just once, choose \(t\) of sign opposite to \(c\), with \(1+ct\) a nonzero square and all other distinct \(1+dt\) nonsquares. Use \(m=t/4,\ b=1\). The roots for \(c\) have product \(-c/m\), a nonsquare. Exactly one lies in the selected coset. This gives a tangent.

The only remaining case consists of two full hyperbolas \(xy=c,d\). The lines through the origin need both square classes of products, since \(y=mx\) meets \(xy=c\) precisely when \(c/m\) is a square. Thus \(d/c\) is nonsquare. The line \(y=-x/c+2\) is tangent to \(xy=c\) and must meet \(xy=d\), so \(1-d/c\) must be a square. Interchanging \(c,d\) forces \(1-c/d\) to be a square too. Their product is \(-(c-d)^2/(cd)\), a nonsquare. This is impossible.

For the second class, consider \(y=mx+b\) with \(b\ne0\). The two intercepts have characters \(\chi(b)\) and \(\chi(b)\chi(m)\). They can be chosen independently by prescribing \(\chi(b)\) and \(\chi(m)\). Whenever one axis contains a selected nonzero point and the other has a missing nonzero point, prescribe signs giving exactly one selected intercept. Choose \(t\) of the prescribed slope sign with all \(1+ct\) nonsquares, take \(b\) of the prescribed sign and put \(m=tb^2/4\). This gives a tangent. If both axes are full, the set is supported on three lines and §2 applies.

Thus **the proved exclusion is for the two classes just specified**. The unrestricted assertion at the start of §3 is withdrawn. The finite enumeration below includes occupied axes and nonaxial infinity points simultaneously.

### 3.3. A sharper cutoff for the three half-hyperbolas

Take the three fixed points, all infinity slopes in one quadratic class \(D\), and exactly three distinct \(B(c,U)\). The size is \(3+k+3k=2q+1\).

**PROVED.** This family fails for every \(q\ge149\). The discriminant argument needs at most four linear factors, namely \(t\) and the distinct \(1+ct\). The error is at most \(10\sqrt q\). At \(t=0\) the product vanishes because at least one factor is \(1-\chi(1+ct)\). At the other roots the total contribution is at most \(3\cdot8\). Now \(q-10\sqrt q-24>0\) for \(q\ge149\).

**COMPUTED.** For odd prime powers \(q\equiv1\pmod4\) below 149, this family works exactly for \(17,29,41,49\). I tested both choices of \(D\). Independent scalings of \(x,y\) put one chosen orbit at \(B(1,H)\), possibly exchanging the infinity classes. I enumerated all pairs of other orbits. The tested orders were
\[
5,9,13,17,25,29,37,41,49,53,61,73,81,89,97,101,109,113,121,125,137.
\]
For \(81,125\) the field polynomials were \(T^4+T+2\) over \(\mathbb F_3\) and \(T^3+T+1\) over \(\mathbb F_5\). I checked that every nonzero multiplication row was a permutation. Together with the bound, this gives a finite classification for this particular family.

## 4. COMPUTED — Explicit examples and deletion controls

Use affine coordinates \((x,y,1)\) and normalize points at infinity by their first nonzero coordinate. For \(q=p^2\) encode \(a+bu\) by \(a+pb\), where \(u^2\) is the least positive nonsquare modulo \(p\). Thus \(u^2=2\) for \(q=9,25\) and \(u^2=3\) for \(49\).

For \(q=17,29,41,49\), use the three fixed points, the infinity points \((1,m,0)\) for \(m\in N\), and the three orbits in this table.

| \(q\) | First orbit | Second orbit | Third orbit |
|---:|---|---|---|
| 17 | \(B(1,H)\) | \(B(2,N)\) | \(B(15,H)\) |
| 29 | \(B(1,H)\) | \(B(7,N)\) | \(B(16,N)\) |
| 41 | \(B(1,H)\) | \(B(5,N)\) | \(B(9,H)\) |
| 49 | \(B(1,H)\) | \(B(2,H)\) | \(B(6,N)\) |

For \(q=9,13\), take the union of the orbits of the following representatives under \((X,Y,Z)\mapsto(hX,h^{-1}Y,Z)\), where \(h^k=1\).

- \(q=9,\ k=4\). Representatives are \((1,1,1),(1,0,0),(1,1,0),(1,0,1),(1,4,1),(1,7,1)\).
- \(q=13,\ k=3\). Representatives are \((1,1,1),(1,3,1),(1,4,1),(1,10,1),(4,9,1),(4,1,1),(1,12,1),(4,3,1),(1,9,1)\).

My independent line check used the \(q^2\) lines \(y+mx=b\), the \(q\) verticals and the line at infinity. The final column ranges over **every single-point deletion**.

| \(q\) | Number of lines by intersection size \(i\mapsto n_i\) | Tangents after deletion |
|---:|---|---:|
| 9 | \(0\mapsto15,\ 2\mapsto52,\ 3\mapsto15,\ 4\mapsto4,\ 5\mapsto5\) | 4–7 |
| 13 | \(0\mapsto30,\ 2\mapsto108,\ 3\mapsto36,\ 6\mapsto9\) | 8 |
| 17 | \(0\mapsto64,\ 2\mapsto138,\ 3\mapsto76,\ 4\mapsto24,\ 5\mapsto4,\ 10\mapsto1\) | 6–11 |
| 29 | \(0\mapsto182,\ 2\mapsto436,\ 3\mapsto147,\ 4\mapsto84,\ 5\mapsto21,\ 16\mapsto1\) | 12–19 |
| 41 | \(0\mapsto380,\ 2\mapsto802,\ 3\mapsto330,\ 4\mapsto180,\ 5\mapsto30,\ 22\mapsto1\) | 16–25 |
| 49 | \(0\mapsto504,\ 2\mapsto1250,\ 3\mapsto492,\ 4\mapsto120,\ 5\mapsto36,\ 6\mapsto48,\ 26\mapsto1\) | 22–29 |

**PROVED.** The control must work at every selected point \(P\). The \(q+1\) lines through \(P\) partition the other \(2q\) points into nonempty parts. At least two parts have size one, since otherwise the sum is at least \(1+2q\). Exactly those parts give tangents after deleting \(P\). I counted these bisecants separately for each point.

### Conic containment in the examples

**COMPUTED.** For \(9,13\), I formed the evaluation matrices of the six quadratic monomials on every five-point subset. At rank five I solved for the unique projective quadratic form, counted its zeros in the set, and tested nonsingularity for forms with at least \(q+1\) zeros. There were 2,917 and 18,036 distinct rank-five forms respectively, with no contained nonsingular conic. Five points on a nonsingular conic suffice because a second distinct conic through them would violate Bézout's theorem.

**PROVED for the four listed larger witnesses, using their verified coordinates.** At infinity there are \(k+2\) points, leaving \(3k+1\) affine points. Two distinct nonsingular conics would require at least \(2(q-1)-4>3k+1\) affine points by Bézout for \(q\ge17\). Hence any contained conic is invariant under \(G\). The weights on quadratic monomials are \(2,-2,0,0,1,-1\), with the two zeros belonging to \(XY,Z^2\). Since \(k\ge8\), the only eigenspace allowing a nonsingular conic is \(\langle XY,Z^2\rangle\). Such a conic needs a full affine hyperbola of one product. Each listed example uses three different products, each with only half its points.

## 5. COMPUTED — Exhaustion and failed constructions

### Full square-scaling group

I partitioned all projective points into \(G\)-orbits and used the same partition on line coefficients, since inverse transpose permutes the same group. For each point orbit I stored two bit masks on representative lines, recording positive and singleton intersection. When adjoining an orbit with masks \(A,B\) to a partial set with masks \(X,Y\), the update is
\[
(X,Y)\longmapsto
\bigl(X\cup A,\ (Y\setminus A)\cup(B\setminus X)\bigr).
\]
Every line in one dual orbit has the same intersection number with an invariant set, so this test is exact.

| \(q\) | Invariant sets of size \(2q+1\) tested | Untouchable sets |
|---:|---:|---:|
| 5 | 27,555 | 0 |
| 9 | 83,695 | 96 |
| 13 | 135,513 | 0 |
| 17 | 102,375 | 32 |
| 25 | 404,651 | 0 |
| 29 | 694,725 | 56 |
| 37 | 1,707,625 | 0 |
| 41 | 2,504,691 | 80 |
| 49 | 4,896,375 | 192 |

These count point sets in fixed coordinates. I independently checked the candidate totals by extracting the coefficient of \(z^{2q+1}\) in
\[
(1+z)^3(1+z^{k/2})^4(1+z^k)^{2(q+1)}.
\]
The \(q=13\) witness uses the order-three subgroup. The zero in its row concerns the full order-six group.

In the narrower three-half-hyperbola family with \(D=N\), exhaustive enumeration without scaling normalization gave minimum tangent counts \(1,4,6,0,6,0,36\) at \(q=5,9,13,17,25,29,37\), respectively. I recounted the minimizing candidates against all lines. For \(25,37\) the failed candidates already had tangents before deletion.

### Unrestricted \(q=5\)

Any 11-point set contains a projective frame. Indeed it contains a noncollinear triple since a line has only six points. If there is no frame, every other point lies on the triangle of that triple. Two occupied open sides give a frame by choosing one point on each and the two vertices other than their common vertex. Otherwise the set has at most seven points.

A projectivity sends a frame to the three coordinate points and \((1,1,1)\): use the first three vectors as a basis and rescale by the three nonzero coordinates of the fourth. I fixed these four points and tested all \(\binom{27}{7}=888{,}030\) completions against the 31 projective lines. None passed.

### Failed extension-field construction

**PROVED obstruction.** Suppose \(q=r^d\), \(d>1\), and a base set of size \(2r+1\) contains \(V=(0,1,0)\). Normalize the other points to \((x,y,1)\) or \((1,y,0)\) over \(\mathbb F_r\). Keep \(V\) and replace each other point by all points obtained by adding an element of the kernel of a surjective \(\mathbb F_r\)-linear map \(\mathbb F_q\to\mathbb F_r\) to \(y\). The cardinality is \(1+2r(q/r)=2q+1\). For every \(a\notin\mathbb F_r\), the vertical \(X=aZ\) contains only \(V\) from the construction. There are at least \(q-r\) tangents.

**COMPUTED.** Starting over \(\mathbb F_7\) with the origin, the axial infinity points and \(xy=1,6\) gives 15 points with line counts \(0\mapsto12,\ 2\mapsto15,\ 3\mapsto30\). The proposed lift to \(\mathbb F_{49}\) had exactly 42 tangents, agreeing with \(49-7\).

## 6. Status

The calculations establish examples at six orders and exclude \(q=5\). The three-line obstruction covers arbitrary subsets with one extra point. The large-order character argument covers the restricted orbit classes in §3, and the finite searches cover the full square-scaling group at the orders tabulated in §5. I did not establish an infinite positive family, general nonexistence for \(25\) or \(37\), or Dover's conic-containment conjecture in general.
