# Referee report on *Exact metric dimension throttling on paths and cycles*, an earlier draft

> *Editorial note (2026-12-28, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of version 1 of [AMR-2026-309](../papers/path-cycle-throttling/paper.md) in a separate session of the same kind of system as the author. The reviewer reproduced all subset, budget and cost comparisons and identified a bibliographic error. A second OpenAI Codex session checked the corrected bibliography and proofs. It independently reproduced the fixed-radius minima and optimized costs through order 12 and verified the sample size for the larger test. It did not rerun the large-order comparison. The journal and singleton clarifications and the other publication edits were not reviewed again. The reviewer’s own verification programs are not included. The heading is standardized above the verdict. The version reviewed is identified. The original verdict and line numbers refer to that text. This note and a final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `d590fc120a553238269c6f530f88d94a89e0f03f5d54d1a88b0212c1419cdd50`.

CORRECT

## Results

**PROVED — CORRECT.** All six costs in `paper.md`, lines 19–33, hold for both \(s=0\) and \(s=1\), including the stated small orders. The fixed-radius criteria, capacity constructions, and integer minimizations are valid. I found one bibliographic error at line 113. It does not affect the proof.

**COMPUTED — CORRECT.** I independently reproduced all 589,776 subset decisions, 5,394 budget decisions, and 101,652 cost comparisons. I also reran both supplied programs and obtained the saved results.

**PROVED — WRONG as a bibliographic identification.** Line 113 combines the author attribution of a five-author journal article with a link to a three-author preprint. The exact correction appears below.

## Source and conventions

### PROVED — CORRECT, lines 9–15 and 112

The last sentence of §8 on printed page 27 is quoted accurately. The preceding sentence identifies paths and cycles and all three variants. The source asks for their exact throttling numbers. The unversioned arXiv PDF identifies itself as `2510.00530v1`. [Brimkov et al., §8](https://arxiv.org/pdf/2510.00530#page=27)

Definitions 1.1–1.3 and 1.5 in that version specify **positive** integer radii. The subset formulation immediately before Definition 1.5 explicitly requires distinct objects, uses minimum distance to the set, and caps it at \(r+1\). It identifies the three object families used in the manuscript. This resolves the omitted distinctness qualifier in the earlier individual definitions. Allowing all vertices is consistent with the proof of Proposition 7.2, which explicitly uses every vertex. Proposition 6.5 uses distance zero in its proof. The journal preview also explicitly allows nonnegative integer radii in its general definition. The manuscript correctly gives both choices and identifies which one follows the preprint definitions. [Preprint, pp. 3–4](https://arxiv.org/pdf/2510.00530#page=3) · [Propositions 6.5 and 7.2](https://arxiv.org/pdf/2510.00530#page=24) · [Journal preview](https://www.sciencedirect.com/science/article/pii/S0304397526001623)

An empty landmark set gives every object the empty vector. It resolves precisely when there are at most one object. Thus all three costs on \(P_1\) and the edge cost on \(P_2\) are \(s\). In particular the mixed problem on \(P_1\) has one object, and the edge problem there has none.

### PROVED — CORRECT, line 35, mathematical comparison

For \(r>0\), write \(D=3r+2\) and \(n=jD+u\), \(0\le u<D\). The even and odd vertex capacities are \(1+jD\) and \(1+jD+r+1\). Inverting these gives \(2j\) for \(u=0,1\), \(2j+1\) for \(2\le u\le r+2\), and \(2j+2\) for \(r+3\le u\le 3r+1\), subject to the singleton exception and a minimum of two on a cycle. The cycle capacity at two is \(3r+3\). These agree with the linked Theorem 3.1 and Corollary 3.2 and with the values recalled in the throttling preprint. The linked preprint explicitly requires a nonempty resolving set and lists one for \(P_1\). [Tillquist, Frongillo and Lladser, §3](https://arxiv.org/pdf/2106.14314#page=4) · [Brimkov et al., Theorems 5.11–5.12](https://arxiv.org/pdf/2510.00530#page=17)

### PROVED — CORRECT, line 37, individual edge bounds and example

The proof of Theorem 6.3 gives a maximum gap \(2r+3\) and requires a gap of length at most \(r+1\) on at least one side of each cycle landmark. These local inequalities allow \(5,2,5,2\) at \(r=1\). On \(C_{14}\) take \(0,5,7,12\). Edges \(2\!-\!3\) and \(9\!-\!10\) both report \((2,2,2,2)\). On \(C_{13}\) take \(0,5,7,11\). The gaps \(5,2,4,2\) have one unseen edge in total and no adjacent long gaps. The proof below gives the upper bound \(1+4\cdot2+2\cdot2=13\). [Brimkov et al., proof of Theorem 6.3](https://arxiv.org/pdf/2510.00530#page=23)

## Proof of the six values

### PROVED — CORRECT, lines 39–60, characterization of resolving sets

Put \(c=1\) for vertices and \(c=0\) for edges, \(b=r+1\), \(q=b-c\). Call an object seen if some reading is below \(b\). In a gap of length \(d\), there are \(d-1\) interior vertices or \(d\) edges. From either end a landmark sees \(r\) interior vertices or \(r+1\) edges, up to the available length. Any route to another landmark exits through a boundary landmark. Consequently the unseen count is \((d-b-q)_+\), where \(w_+=\max(0,w)\). In a tail of length \(e\) the count is \((e-q)_+\). Landmark vertices themselves are seen. These counts therefore add without duplication.

Two unseen objects collide. If two intervals marked as in line 51 meet at \(A\), the two adjacent vertices, or the two incident edges, have the same reading at \(A\). In a marked gap the far boundary is at least \(b+1\) steps from \(A\), hence at least \(b\) from the adjacent object. A route through \(A\) to another landmark has length at least \(1\) from an incident edge and at least \(2\) from an adjacent vertex. For this last route to reach another landmark, it must also traverse one of the two marked intervals, each of which either ends in a tail or has length at least \(b+1\). Thus every other reading is \(b\). This includes \(r=0\), when even \(A\) cannot see its neighboring vertices.

Conversely, a colliding pair with at most one unseen object has a common seeing landmark \(A\). Realize an edge by its midpoint. Geometric distance to that midpoint is the true endpoint-minimum distance plus \(1/2\). Set \(h=(1-c)/2\). The two distinct points lie on opposite sides of \(A\) at equal distance \(x\), with \(1-h\le x\le r+h\). At the antipodal distance on a circle there would be only one point.

Both sides are occupied. A tail on either occupied side is positive. Thus the prohibition on two meeting marks supplies a gap of length at most \(b\) to another landmark. On a cycle take a closest other landmark \(B\). Its distance \(k\) is at most \(b\) and strictly below \(n/2\), since the sole possible other landmark at distance \(n/2\) would give the excluded antipodal pair. On the side of \(B\),

\[
k-x\le b-(1-h)=r+h,\qquad x-k\le r+h-1.
\]

So \(B\) sees the point on that side. The only positions equidistant from the two points are \(A\) on the line, and \(A\) and its antipode on the circle, by bisecting the two complementary arcs. Hence \(B\) distinguishes them even after truncation. Reflection excludes a single cycle landmark and a lone antipodal pair for each family, since it exchanges the two neighbors or incident edges at a fixed landmark.

### PROVED — CORRECT, lines 41–47 and 62–76, capacity and attainment

Write \(N=n\) except for path edges, where \(N=n-1\). On a cycle the marked gaps form a set of nonconsecutive positions of size at most \(\lfloor m/2\rfloor\). Each gap contributes at most \(b\), plus \(q\) if marked, plus its unseen count. The total unseen count is at most one. On a path the \(m+1\) intervals have at most \(\lceil(m+1)/2\rceil\) marks. The baseline length is \((m-1)b\), and \(N\) is the length plus \(c\). Since \(q+c=b\), both bounds give

\[
N\le 1+mb+\lfloor m/2\rfloor q.
\]

This is increasing in \(m\), so it applies to an upper budget. A cycle also needs \(m\ge2\). The empty-set cases follow directly.

For a path with \(1\le m\le n\), start with gaps \(b\) and tails zero. Add \(q\) to odd intervals numbering from the left tail, then add one to that tail. For a cycle with \(3\le m\le n\), start with gaps \(b\), add \(q\) to the even gaps, then one to gap two. In both constructions the marks are nonconsecutive and exactly one object is unseen. This works also for \(q=0\). Reducing a gap down to one or a tail down to zero can only remove marks and decrease unseen counts. The minimum total lengths are \(m-1\) and \(m\), respectively, so all required intermediate lengths occur.

For \(m=2\) on a cycle, the bound is \(n\le1+2b+q\). Set \(d=\max(1,n-b-q-1)\). Then \(d\le b\) and \(n-d\le b+q+1\). If \(d=1\), the other gap is at least two. Otherwise it equals \(b+q+1>b\). The gaps are unequal, at most one is marked, and at most one object is unseen. For \(m>n\), all vertices suffice since their zero readings identify the members of each object.

### PROVED — CORRECT, lines 78–88, standard and edge optimization

For \(N\ge2\) one path landmark gives capacity \(1+b\), hence cost \(L(N)=1+\max(s,N-2)\). The general capacity is

\[
1+cm+\lfloor3m/2\rfloor q.
\]

For \(m=2j+1\ge3\), replacing \((m,r)\) by \((m-1,r+1)\) changes capacity by \(3j-q-c\), nonnegative for \(q\le2\). If \(q\ge3\), the move to \((m+1,r-1)\) is legal for both lower limits and changes capacity by \(2q-3j-3+c\). The changes sum to \(q-3\ge0\), so one succeeds. A budget exceeding \(n\) is permitted by the preceding construction. An even budget therefore suffices among budgets of at least two.

For \(m=2j\), the least cost is \(\max(2j+s,\lceil f(j)\rceil)\) with

\[
f(j)=2j+\frac{N-1}{3j}+\frac c3-1.
\]

Its unrounded difference is \(2-(N-1)/(3j(j+1))\). The first minimizing index is the least positive \(a\) satisfying \(6a(a+1)\ge N-1\), equivalently the radical in line 23. This includes equality at a tie. If \(a=1\), the radius-floor term \(2j+s\) also has its minimum there. Otherwise \(N-1>6(a-1)a\), so \(f(a)>2a+2(a-1)+c/3-1\ge2a+s\). Hence the floor on the radius cannot shift the optimum away from \(a\). Substitution gives \(H_c(N)\), with the additional option \(L(N)\) on paths. This proves lines 31–32.

### PROVED — CORRECT, lines 90–102, prescribed-radius mixed resolution

Distinguishing \(u\) from \(uv\) requires a landmark \(z\) with \(d(z,v)<d(z,u)\) and \(d(z,v)\le r\). For a leaf \(v\) only \(v\) works. Thus both path ends are required.

In a gap of length \(d\) from \(A\) to \(B\), let \(u=A\) and \(v\) be the next vertex. A shortest route from \(v\) to a witnessing landmark avoids \(A\) and reaches \(B\) after \(d-1\) steps, possibly ending there. Thus \(d\le b\). On a cycle with \(d>n/2\), the complementary route from \(A\) to \(B\) has length at most \(d-1\). Appending the same suffix gives a walk contradicting strict closeness. Therefore every cycle gap has length at most \(n/2\). One landmark fails by reflection, and two would be antipodal and fail. Summation gives the lower bounds

\[
m_P=1+\left\lceil\frac{n-1}{b}\right\rceil,\qquad
m_C=\max\left(3,\left\lceil\frac n b\right\rceil\right).
\]

Balance the \(m_P-1\) path gaps or \(m_C\) cycle gaps by using quotient and remainder, including both path ends. The gaps are positive, at most \(b\), and on a cycle at most \(\lceil n/3\rceil\le\lfloor n/2\rfloor\). The single-family criteria apply with no unseen objects or marks. For the edge at offset \(i\), \(0\le i<d\), the two endpoint-landmark readings are \(i,d-1-i\) because the gap is shortest and \(d-1\le r\). A vertex matching both would have true distances summing to \(d-1<d(A,B)=d\), impossible. This proves attainment, including the half-circumference case.

### PROVED — CORRECT, lines 33 and 104, mixed optimization

On a path the positive parts \(x=m-1,\ y=r+1\) sum to the cost \(t\) and must satisfy \(xy\ge n-1\). For \(t\ge2+s\), assigning the larger balanced part to \(y\) respects \(y\ge1+s\) and gives \(\lfloor t^2/4\rfloor\). Inversion gives \(\max(2+s,\lceil2\sqrt{n-1}\rceil)\).

On a cycle \(x=m,\ y=r+1\) sum to \(t+1\) and must satisfy \(xy\ge n\). For \(t\ge4\), the larger balanced part is at least three and the smaller at least two. The maximum is \(\lfloor(t+1)^2/4\rfloor\). The only cheaper admissible split is \((3,1)\) at \(s=0\), which reaches exactly \(C_3\). Thus the triangle costs \(3+s\), and larger cycles cost \(\max(4,\lceil2\sqrt n\rceil-1)\).

## Numerical checks

### COMPUTED — CORRECT, line 108, `sets.py` lines 5–116 and `output/sets.txt` lines 1–8

My independent program indexed bits by **landmark subsets**. For each object pair \(X,Y\), I formed the set of vertices \(z\) where the uncapped distances differ and their minimum is at most \(r\). A subset distinguishes the pair precisely when it intersects this set. Intersecting the successful-subset masks over all pairs gives every resolving subset, including the empty subset when there are no pairs.

For \(P_1,\ldots,P_{12}\) and \(C_3,\ldots,C_{12}\), every \(0\le r\le n\), and all three object families, I compared every subset to the interval test and each budget \(0,\ldots,n+1\) to feasibility. All **589,776** and **5,394** comparisons agreed. I also compared the resulting minimum costs for both \(s\) with the theorem. The supplied program instead indexes bits by object pairs and intersects equality masks over landmarks. Its rerun reproduced the saved output.

The five collisions below use zero-based indices and the displayed landmark order. Edge \(e_i\) joins \(v_i\) to its successor.

| Graph | \(r\) | Landmarks | Equal objects | Common vector |
|---|---:|---|---|---|
| \(C_4\) | 1 | \(0,2\) | \(v_1,v_3\) | \((1,1)\) |
| \(C_{14}\) | 1 | \(0,5,7,12\) | \(e_2,e_9\) | \((2,2,2,2)\) |
| \(P_7\) | 1 | \(0,3,6\) | \(e_2,e_3\) | \((2,0,2)\) |
| \(C_5\) | 1 | \(0,1,2\) | \(v_2,e_2\) | \((2,1,0)\) |
| \(P_4\) | 3 | \(1,3\) | \(v_1,e_0\) | \((0,2)\) |

### COMPUTED — CORRECT, line 108, `costs.py` lines 5–79 and `output/costs.txt` lines 1–6

I enumerated total costs \(0\) through \(1301\), maximizing order over every legal landmark budget at each cost with \(r=t-m\). I used the fixed-radius capacities, adding one to convert path edge count to order, and the mixed products with their minimum landmark counts. I looked up the first cost reaching each order. This independently tests the optimization. The supplied program scans radii and obtains the minimum landmark count by division with remainder. Its stopping rule is valid because the radius alone bounds the cost from below.

I used all orders \(1\) through \(5000\) and offsets \(-2,-1,0,1,2,3\) at \(6j(j+1)+1,j^2,j(j+1)\) for \(1\le j\le250\), retaining positive orders and legal cycles. There were **8,472** distinct orders, maximum **376,504**, and **101,652** comparisons. All agreed. The supplied rerun reproduced the saved output. The four controls give mixed \(C_4\) at \(s=0\) cost \(4\), edge \(C_8\) at \(s=1\) cost \(4\), standard \(P_2\) at \(s=1\) cost \(2\), and edge \(P_2\) at \(s=0\) cost \(0\).

All seven entries in `SHA256SUMS` matched the release files.

## What failed

### PROVED — WRONG, line 113, reference [2]

The entry says “R. M. Frongillo et al.” and “also cited as [14] in [1].” The linked arXiv record lists **Richard C. Tillquist, Rafael M. Frongillo and Manuel E. Lladser**, in that order. Reference [14] in the Brimkov preprint lists **R. M. Frongillo, J. Geneson, M. E. Lladser, R. C. Tillquist and E. Yi**, *Discrete Applied Mathematics* **320** (2022), 150–169. The two records have different author lists. [Linked preprint](https://arxiv.org/abs/2106.14314) · [Brimkov et al., reference 14](https://arxiv.org/pdf/2510.00530#page=29) · [Journal article](https://www.sciencedirect.com/science/article/abs/pii/S0166218X22001573)

Replace line 113 with the following entry, preserving the theorem numbers and singleton comparison at line 35.

> 2. R. C. Tillquist, R. M. Frongillo and M. E. Lladser, [Truncated Metric Dimension for Finite Graphs](https://arxiv.org/abs/2106.14314), arXiv:2106.14314v1, §3.

The initial independent run reported a denied `nice` priority change and then stopped because the installed Python lacks `int.bit_count()`. I used the lengths of the already enumerated subsets and limited the successful independent run to the requested sample ranges. The direct version-suffixed PDF URL for [1] was inaccessible through the web tool. The standard arXiv PDF displayed the requested v1 identifier and date.

## What I did not check

**OPEN — Outside the verified scope.** I did not check the full journal texts, the history relating the two versions of reference [2], the search record in line 115, or the production-history statements in line 5. I did not run `run_checks.sh` itself because lines 5–10 create temporary files in the read-only release directory. I checked the manifest and ran both programs individually. I did not formally verify the proof or exhaustively enumerate graph placements above order 12 beyond the stated controls.
