# Referee report on *Facets of bond polytopes after common-edge deletion*, version 1

> *Editorial note (2026-12-30, added on publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on an earlier draft of [AMR-2026-409](../papers/bond-deletion-facets/paper.md), version 1. The referee worked in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The draft gave the second component of the side-two column the wrong sign. The overlap reviewer checked the corrected sign and counterexample and found a mislabeled slack in §4. The example now assigns slack two to B₁₁ in the first block. This last edit received no further referee review. The referee’s own verification programs are not included. The verdict and line numbers refer to the draft reviewed. This copy adds the publication heading, this note and a final newline where needed. The heading replaces the original heading where present. Progress lines are omitted where present, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `ef6de561e9740870f592cc708491de09269a82149a58f9b3179abdf7e4ed422a`.

WRONG

**PROVED — The two-summand rule in `paper.md:41` can print an invalid inequality.** Change the second column from \((-b,-c)\) to \((-b,c)\). The general matching equations (1), the proof of Theorem 1, and `programs/check.py:187–188` give the correct sign. The error affects the explicit instructions for answering Question 2. The remaining mathematical results are **CORRECT** with this repair.

**COMPUTED —** I reproduced the reported facet counts and small-graph comparisons under both conventions. An independent implementation also reproduced the failure of the printed sign on two triangles.

## 1. PROVED — WRONG — Two-summand columns and counterexample

**`paper.md:23–41`, specifically line 41.** The paper says “the columns are \((b,-t)\) on side one and \((-b,-c)\) on side two.” With \(t_i=b_i-c_i\), the two matching equations are equivalent to
\[
b_1-b_2=0,\qquad -t_1+b_2-t_2=-t_1+c_2=0.
\]
Thus the columns must be
\[
\boxed{(b,-t)\text{ on side one},\qquad (-b,c)\text{ on side two}.}
\]
Equivalently, one can reverse the entire second equation and use \((b,t)\) and \((-b,-c)\).

### Complete counterexample

Take triangles \(uva\) and \(uvb\), identify \(uv\), and delete it. The result is the cycle \(u,a,v,b,u\). Both deletions are connected. On each triangle, in coordinates \((x,y,z)=(x_{uw},x_{vw},x_{uv})\) with \(w=a\) or \(b\), take
\[
x-y-z\le 0.
\]
The three nontrivial local vectors are \(110,101,011\), with slacks \(0,0,2\). The optional origin has slack zero. The row defines a facet in both conventions. The first two tight points span an edge of the ordinary triangle, and together with the origin they span a triangle in the three-dimensional hull with zero.

Here \(b=0,\ c=-1,\ t=1\). The printed columns are \((0,-1)\) and \((0,1)\). They pass the opposite-pair test with weights \(1,1\), yielding
\[
x_{ua}-x_{va}+x_{ub}-x_{vb}\le 0.
\]
The bond with shores \(\{u\}\) and \(\{a,v,b\}\) has vector \((1,0,1,0)\). Its second shore induces the path \(a,v,b\). The left side is \(2\), violating the row. In (1) the same weights give \(\sum_i t_i=2\) and \(\beta=0\), so (1) rejects them.

**COMPUTED.** I evaluated the local slacks and all four separating vectors of this cycle. In the order \(0101,0110,1001,1010\), the erroneous left sides are \(-2,0,0,2\) under either convention.

## 2. PROVED — CORRECT — Source, scope and abstract

**`paper.md:9,13–19,97,174,182`.** The quotation agrees with [Kolman and Tiwary, arXiv v2, §6, Question 2, p. 13](https://arxiv.org/pdf/2601.11119v2#page=13). The question asks for a description after removal of the common edge, with input inequalities suggested as a possible means. The preceding paragraph discusses additivity of extension complexity separately. The paper correctly limits its additive estimate to the case of at least two connected deletions. Its description with one connected deletion uses graph paths as well as the local inequalities.

The operation agrees with [v2, p. 2](https://arxiv.org/pdf/2601.11119v2#page=2). The connected-summand cases agree with [Lemma 2(3–4), p. 4](https://arxiv.org/pdf/2601.11119v2#page=4). The distinction between the actual edge and a shore-separation coordinate on a subgraph is material, as the triangle example in §5 below shows. The source uses subgraphs in [Lemma 6, p. 7](https://arxiv.org/pdf/2601.11119v2#page=7) and counts facets of extending polytopes in [§2, p. 3](https://arxiv.org/pdf/2601.11119v2#page=3).

The convention issue is real. The source describes connected shores and minimal cuts on [p. 1](https://arxiv.org/pdf/2601.11119v2#page=1), and gives the \(4+12\) facet counts for \(K_4\) on [p. 6](https://arxiv.org/pdf/2601.11119v2#page=6). The independent calculation below gives those counts with zero. The convention counting the empty graph as connected appears in [Chimani, Juhnke-Kubitzke and Nover, §2, p. 4](https://arxiv.org/pdf/2012.06288#page=4). Treating both conventions covers the ambiguity.

The abstract's sharpness statements hold for certificates using local facet rows in (1)–(2), as specified at lines 110 and 158. The statement concerns the number of rows in such a certificate. If arbitrary valid inequalities may be prepared for each target facet at no cost, line 51 itself gives one combined valid inequality per side. I would add “local facet rows in our matching rule” to the abstract's necessity claim to make its quantifier explicit.

## 3. PROVED — CORRECT — Theorem 1 apart from the sign in line 41

### Bond decomposition

**`paper.md:43–49`, equation (3).** Let \(A_i\) and \(B_i\) be the surviving coordinates of local bond vectors at flags \(0\) and \(1\), respectively. Include zero in \(A_i\) when requested. Every component of \(H_i=G_i-e\) contains a terminal, since adding just \(uv\) connects \(G_i\).

If \(u,v\) are on the same shore, the other nonempty shore avoids the terminals. Connectivity puts it entirely in one block \(i\). A path in the terminal shore between local vertices can only leave and return at terminals. Replace each such excursion by \(uv\) or by a stationary step. The local terminal shore is connected in \(G_i\), giving an element of \(A_i\). Conversely, a local terminal shore connected using \(uv\) stays connected globally because some \(H_j\), \(j\ne i\), supplies a replacement path. All remaining components attach at a terminal. The optional origin may be inserted separately.

If the terminals are separated, a vertex on the \(u\)-shore in a block can reach the outside on that shore only via \(u\). A path to \(u\) up to its first visit to \(u\) therefore stays in that block. The same argument applies at \(v\). Conversely, orient all local separating partitions by the terminal they contain and join the corresponding shores. They are connected at their common terminals. Each \(B_i\) is nonempty because removing \(e\) from a spanning tree containing it yields such shores. Hence the complete vector set is
\[
V=\bigcup_i\iota_i A_i\ \cup\ \prod_i B_i.
\]

### Valid rows and exact constants

**`paper.md:23–39,51–53`, equations (1)–(2).** A matched lift bounds every individual point by the common \(b_i=\beta\) and every product point by \(\sum_i t_i=\beta\). Conversely, for a valid global row \(\sum_i a_ix_i\le\beta\), set
\[
t_i=\max_{y\in B_i}a_i y.
\]
These maxima exist, and the maximizing choices occur simultaneously in the product. Thus \(\sum_i t_i\le\beta\). Add the difference to one \(t_i\). The local rows \(a_ix_i+(\beta-t_i)z\le\beta\) now hold at both flags. This argument covers \(\beta<0\) and empty individual classes.

Affine Farkas gives each local row as a nonnegative combination of the input rows with a possible extra \(0\le1\). For a nonsingleton choose a linear functional of positive width. Dual optimal multipliers for the functional and its negative give opposite normals, and their right sides sum to the width. Dividing the sum by that width produces \(0\le1\) exactly. For a singleton the paper explicitly appends this row and counts it. If \(H_i\) is connected, it has a terminal path of length at least two. A spanning tree of \(G_i\) has at least two edges, and its distinct fundamental cuts differ on the tree edges. Thus the required nonsingleton exists.

### Supports, equations and facet filtering

**`paper.md:35–41,55`.** There are \(k-1\) equalities comparing right sides and one equality for the sum of the \(t_i\). Write their matrix as \(M\). A positive kernel vector on a support \(S\) with nullity exceeding one admits an independent kernel direction. Subtract a multiple of the vector so the ratios of direction to vector have both signs. Moving each way to the first vanishing coordinate expresses the vector as a convex combination on smaller supports. Induction gives generation by the one-dimensional positive kernels. Their sizes are at most \(\mathop{\mathrm{rank}}\nolimitsM+1\le k+1\).

For two sides, with the corrected columns, a singleton requires a zero column. A pair requires opposite nonzero directions, and a triple requires rank two with all cyclic minors of one strict sign after a possible simultaneous reversal. This gives the stated candidate bound. These tests concern positive dependence, so opposite directions allow unequal lengths.

Every valid row is generated by these projected rows. In particular both signs of each affine equation are generated. A row tight everywhere in such a sum has only everywhere-tight summands with positive weights, since all slacks are nonnegative. Thus the generated equations span the affine equations. At a relative interior point of a facet some inequality proper on the hull must be tight, or there would be a relative neighborhood inside the hull. Its face contains the facet and is proper, so it defines that facet. On product points the slack is the sum of local separating slacks, giving the exact tight-set test in line 55. A singleton has no proper nonempty facet to retain under this filter.

## 4. PROVED — CORRECT — Extension size

**`paper.md:57–71`, equation (4).** Write \(\lambda_i=\alpha_i+z\). For nonnegative scales the local decomposition of \((x_i,z)\in\lambda_i P_i\) assigns mass \(z\) to flag one and \(\alpha_i\) to flag zero. For \(z>0\), divide each separating distribution by \(z\), take their product, and multiply it by \(z\). This realizes all the separating marginals with total mass \(z\). For \(z=0\) omit the product. Insert the remaining local distributions individually. Their combined mass is \(1\). Conversely, group a global combination according to (3), assigning any duplicate origin to one individual class. This gives (4).

For a bounded extension \(Q_i=\{y:Ay\le b,\ Dy=f\}\), the system at scale \(\lambda_i\) uses \(Ay\le\lambda_i b,\ Dy=\lambda_i f\). The zero-scale system has only the zero vector by boundedness. For \(\lambda_i<0\), every \(p\in Q_i\) gives \(A(y-\lambda_i p)\le0,\ D(y-\lambda_i p)=0\). Boundedness forces \(y=\lambda_i p\) for every \(p\), impossible if there are two distinct points. On a nonsingleton side this forces a nonnegative scale, whence the projected flag \(z\ge0\). All other scales are now nonnegative by \(\alpha_i\ge0\). The mass equation bounds the scales by one, so the extension is bounded. Only the \(k\) mass inequalities are added. This proves
\[
\mathrm{xc}(\mathrm{BOND}(G))\le \sum_i\mathrm{xc}(P_i)+k.
\]
For \(k=2\) the overhead is two.

## 5. PROVED — CORRECT — Bridge correction and disconnected cases

**`paper.md:75–93`, Theorem 2 and equation (5).** If \(H_1\) alone is connected, every other \(H_i\) has two components rooted at \(u,v\). A separating local bond there has to keep each component entirely with its terminal, giving \(B_i=\{0\}\). An individual cut in a bridge block has a replacement path in \(H_1\). For an individual cut in block 1, no other block can connect \(u\) to \(v\). Deleting \(e\) from the connected terminal shore preserves connectivity exactly when there is a surviving terminal path in that shore. Indeed deleting one edge either preserves connectivity or splits the shore into two components containing opposite endpoints.

At flag zero, a path is uncut precisely when its nonnegative edge coordinates sum to zero. Each specified face is the convex hull of its qualifying local vertices, since the equations enforce equality in valid inequalities. The union of these vertex sets and the flag-one vertices is exactly the corrected list. Under the zero convention the origin satisfies every path condition.

For a nonempty intersection with equations, affine Farkas allows arbitrary real coefficients on their rows and nonnegative multipliers on the inequalities, including \(0\le1\). For an empty intersection, infeasibility gives \(0\le-1\). Boundedness of the original polytope supplies a valid finite upper bound for each normal. Adding multiples of \(0\le-1\) or \(0\le1\) gives every desired constant. Thus empty faces impose no restriction in the intersection of valid-row cones. A row valid on every face is valid on their convex hull, proving (5). The support bound counts rows after correction. The corrected input has at least two distinct separating vectors, obtained by cutting different edges of the terminal path in a spanning tree of \(H_1\). This also justifies the nonsingleton step for (4).

**`paper.md:95`, criterion for omitting the correction.** Each simple replacement path has its internal vertices in a component of \(H_1-\{u,v\}\) touching both terminals. Conversely every such component furnishes a path. A connected opposite shore avoiding the terminals lies in one component, so two qualifying components suffice. If there is just one, call it \(C\). Take \(C\) as one shore and all remaining vertices in \(G_1\) as the other. The latter shore is connected by \(e\) and the attachments of every other component. After deletion there is no terminal path on that shore, even through the bridge blocks. The inserted vector cannot coincide with a separating product because it cuts no edge of a fixed replacement path in the global graph outside the crossing interpretation of its partition: more directly, **the crossing vector determines the partition up to reversal in a connected graph**. Starting at \(u\), propagate shore labels along any spanning tree, toggling precisely on the crossing edges. This recovers the disconnected terminal shore of the proposed partition. Finally a binary vector in a convex combination of binary vectors forces agreement in every coordinate of every positive-weight term. Thus the extraneous point changes the hull.

**Complete boundary examples, `paper.md:168–169`.** For two triangles \(uva,uvb\), the cycle cut isolating \(a\) is \(1100\) in order \(ua,va,ub,vb\). Its terminal shore is connected via \(u,b,v\). Requiring an uncut path in the first block loses it because both first-block edges cross. For \(uva\) and the single edge \(uv\), the result is the path \(u,a,v\). Its nontrivial bonds are \(10,01\). Omitting correction admits \(11\) by isolating \(a\) in the triangle. The corrected ordinary hull is \(x_1+x_2=1,\ x_i\ge0\), and adjoining zero gives \(x_1+x_2\le1,\ x_i\ge0\). Both exclude \(11\).

**`paper.md:97`.** With every copy a bridge, the two unions of terminal components are connected separately and disjoint. For disconnected summands every component away from the root edge remains separate. Each connected shore lies in one final component, so two components give just the zero vector and more than two give no such partition. Explicitly adding zero to an empty hull gives \(\{0\}\). This agrees with the disconnected case in the [source's Theorem 5 proof, p. 8](https://arxiv.org/pdf/2601.11119v2#page=8).

## 6. PROVED — CORRECT — Dimension, counts and sharpness for \(D_k\)

**`paper.md:101–110,112–135`.** In edge order \(ua,va,ub,vb,ab\), the individual points are \(11001,00111,11110\) and the separating points are
\[
B_{ij}=(i,1-i,j,1-j,|i-j|),\qquad i,j\in\{0,1\}.
\]
These exhaust the seven nonempty bipartitions of \(K_4\) up to reversal. Write \(p,q,r\) for the respective individual slacks, \(X=s_{00}+s_{11}\), \(Y=s_{01}+s_{10}\). Evaluating the two vector identities of line 118 gives
\[
2t=\beta-r+X=2\beta-p-q+Y,\qquad
\beta=p+q-r+X-Y.
\]
Zero slacks imply \(t=\beta=0\). The individual points span the three-dimensional subspace \(x_1=x_2,\ x_3=x_4\). The differences \(B_{10}-B_{00},B_{01}-B_{00}\) have independent images under \((x_1-x_2,x_3-x_4)\). Thus the normal and flag coefficient also vanish. The linear map from seven row coordinates to seven slacks is invertible.

The contributions per unit to \((\beta,t)\) are therefore
\[
P=(1,1/2),\quad W=(1,1),\quad N=(-1,-1/2),\quad R=(-1,-1)
\]
with multiplicities \(2,2,2,1\), respectively. The cone consists of nonnegative slacks subject to (1), with \(\beta\ge0\) when zero is included. On a support the active equalities must have nullity one for extremality. Otherwise a small two-sided perturbation stays feasible. Conversely nullity one forces every decomposition on that support to be proportional, imposing \(\beta=0\) when the added bound is active.

### Nonzero right sides

**`paper.md:137–141`.** Normalize \(|\beta|=1\). Every block is represented and at most one contains two variables. Two dependent pairs of contributions in that block allow a perturbation preserving its totals. With one variable per block, each \(t_i/\beta\) is \(1/2\) or \(1\). Only two blocks both using \(1/2\) work, with four choices for each allowed sign.

For \(\beta=1\) the other blocks use \(P,W\), with total \(T\ge(k-1)/2\). The double block needs \(t=1-T\le1/2\). At this right side the pairs \(P,W\) and \(W,N\) give \(1/2<t<1\) and \(t>1\), respectively. Only \(P,R\) works, with \(R\) mass \(2T-1\) and \(P\) mass \(2T\). For \(k=2\) this needs a \(W\) on the other side, giving \(2\cdot2\cdot2=8\) mixed choices. For \(k\ge3\) all other blocks may independently choose among four variables, giving \(2k4^{k-1}\).

For \(\beta=-1\) the other blocks use \(N,R\) with total \(T\le-(k-1)/2\). The double block needs \(t=-1-T\ge-1/2\). The pairs \(N,R\) and \(P,R\) give \(-1<t<-1/2\) and \(t<-1\), respectively. The pair \(W,N\) works with \(W\) mass \(-1-2T\) and \(N\) mass \(-2T\). For \(k=2\) the other block must use \(R\), giving \(2\cdot2\cdot2=8\) mixed choices. For \(k\ge3\) there are \(4k3^{k-1}\). All these weights are unique at the fixed normalization. Adjoining zero removes the negative sign.

### Zero right side

**`paper.md:143`.** In each block split the equal positive and negative masses into pairs by taking the smaller remaining mass at each step. Equal \(P,N\) or \(W,R\) masses contribute zero to \(t\), giving six possibilities per block. Equal \(P,R\) masses contribute \(-1/2\) per unit and equal \(W,N\) masses contribute \(1/2\). Pair these contributions until exhausted. Within one block the resulting sum splits as \(P,N\) plus \(W,R\). Across distinct blocks there are eight choices per ordered pair. The balance equations at \(\beta=0\) fix all ratios for each such support. For \(k\ge3\) a missing block enforces \(\beta=0\). For \(k=2\) the four-variable supports have nullity at least two without the added bound and become extreme with that bound active. Single-block rays always have a missing block.

### Projection, dimension and certificates

**`paper.md:145–149`.** A global equation has a matched lift by line 51. All individual slacks vanish. All product slacks vanish, so every local separating slack vanishes by nonnegativity and freedom to choose each factor. Invertibility now forces the zero equation. Hence the dimension is \(5k\).

Every enumerated ray leaves some separating slack zero on every block. The minimum product slack is zero. Any other nonnegative lift of the same row must vanish termwise at a minimizing tuple. Minimizing with one separating choice fixed therefore recovers that choice's local slack in every lift. Individual slacks are read directly. This proves uniqueness. A decomposition into valid global rows lifts to a decomposition of this unique lift, so extremality descends. Distinct rays also stay distinct. Conversely the lifted cone generates all valid rows by the matching proof. For a full-dimensional polytope, a valid nonzero row with tight homogenized rank below the ambient dimension can be perturbed in both directions by an independent form vanishing on its tight points, taking the perturbation small on the finitely many other points. At facet rank every nonnegative summand vanishes on the same facet, forcing proportionality. This proves the counts.

| \(k\) | Zero adjoined | Negative | Zero | Positive |
|---|---|---:|---:|---:|
| 2 | No | 12 | 12 | 12 |
| 2 | Yes | 0 | 28 | 12 |
| \(k\ge3\) | No | \(4k3^{k-1}\) | \(6k+8k(k-1)\) | \(2k4^{k-1}\) |
| \(k\ge3\) | Yes | 0 | \(6k+8k(k-1)\) | \(2k4^{k-1}\) |

For ordinary bonds the local slack cone is an orthant. With zero included, on the chosen \(P,R\) support it is \(p\ge r\ge0\). A mixed positive block has \(p>r>0\), requiring both rays \((1,0),(1,1)\). Other blocks use one positive unit each. No outside coordinate can cancel in a nonnegative sum. Uniqueness of the lift forces \(k+1\) local facet rows for all positive facets when \(k\ge3\) and for the eight mixed positive facets when \(k=2\). The four remaining positive facets at \(k=2\) use two \(P\) units. The trivial row has all separating slacks positive and cannot reduce these counts.

**`paper.md:151–158`, explicit example.** The first block normal is \((0,1,0,1,1)\) and the second is \((-1,-1,1,1,0)\). Take \(\beta=2,\ t_1=2,\ t_2=0\). The first block has individual slacks \((0,0,0)\) and separating slacks \((2,0,0,0)\) in order \(00,01,10,11\). The second has individual slacks \((4,0,2)\) and separating slacks \((0,0,0,0)\). Thus
\[
x_{va_1}+x_{vb_1}+x_{a_1b_1}
-x_{ua_2}-x_{va_2}+x_{ub_2}+x_{vb_2}\le2
\]
has precisely the \(W\) and \(P,R\) lift above. This proves facetness and the three-row minimum under both conventions.

## 7. COMPUTED — CORRECT — Finite checks and release

**`paper.md:160–170`, `programs/check.py:20–42,53–117,128–205,208–295`, `output/check.txt:1–8`.** I wrote independent integer-arithmetic programs `referee.py` and `extra.py` in the working folder. I enumerated shore subsets with vertex 0 fixed outside, tested each shore separately by reachability, and computed the crossing vectors directly. For the bridge correction I tested reachability of terminal 1 from 0 along uncut surviving edges. For facets I intersected the dual cone of a homogenized affine basis with the remaining point inequalities, using exact integer elimination and incidence sets. I generated local rows and matched supports of sizes one through three, checked validity on the direct vectors, compared facet incidences, and checked the rank of the generated equations. I repeated the connected-output pair comparisons with the sides reversed.

For each convention the 28 labeled rooted inputs on two through four vertices gave the following unordered pairs with repetition.

| Deletions connected | Pairs | Result |
|---|---:|---|
| Both | 120 | All vertex and facet comparisons passed |
| Exactly one | 195 | All corrected comparisons passed, 182 vertex sets changed when correction was omitted |
| Neither | 91 | Direct vector set was \(\{0\}\) in every case |

The last 91 pairs extend the release's stated pair range. The other counts also follow from 15 connected deletions and 13 bridge deletions. Among the 15, only the four-vertex graph with two private vertices both adjacent to both terminals and no private edge has two qualifying components. Hence \(14\cdot13=182\) changes.

| Copies | Zero adjoined | Vertices | Dimension | Negative | Zero | Positive | Total facets |
|---|---|---:|---:|---:|---:|---:|---:|
| 2 | No | 22 | 10 | 12 | 12 | 12 | 36 |
| 2 | Yes | 23 | 10 | 0 | 28 | 12 | 40 |
| 3 | No | 73 | 15 | 108 | 66 | 96 | 270 |
| 3 | Yes | 74 | 15 | 0 | 66 | 96 | 162 |

For \(D_2\), restricting to at most two rows recovered 20 and 32 facets respectively and missed the displayed witness both times. For the original \(K_4\) in six edge coordinates, I obtained dimension six under both conventions, with sign counts \((3,0,4)\) and \((0,12,4)\).

**PROVED — CORRECT — Scope of the bundled algorithm.** `check.py:20–42` seeds both shores and traverses only uncut edges, so reaching every vertex is equivalent to connectedness of both shores. Lines 53–103 choose affine coordinates and invert a relative simplex. Lines 104–117 combine a visible and a strictly nonvisible facet exactly when their common face is a ridge. The test excludes a third facet containing the common face. In the face lattice a ridge lies in exactly two facets, and any face of higher codimension lies in at least three, as seen by taking a transverse section. The new plane has zero slack on the added point and the common ridge. The supporting rows that stay valid are retained. This supplies the incremental hull step, including points coplanar with retained facets.

Lines 142–150 implement the vertex version of the path faces. Lines 187–188 store slack \(b-a x-cz\), so `-row[-2]` on the right equals \(+c\). This explains why the program passes despite line 41. Lines 191–205 test validity, relative facet rank and equation rank. Lines 222–246 skip the two-bridge pairs as advertised. Lines 249–288 check the negative controls, dimensions, signs and facet incidences. The release script verified all five listed hashes and reproduced the saved output exactly.

## 8. OPEN — What failed and what I did not check

- **WRONG — PROVED.** The printed second-side sign at `paper.md:41` fails on two triangles. The one-character repair above restores agreement with (1) and the released implementation. The reported computations test the corrected sign.
- **OPEN — `paper.md:9,158,174,182`.** The argument leaves unrestricted additive extension complexity in the one-connected-deletion case, polynomial size of conversion (5) in the original row counts, and optimal growth in the total number of input inequalities unresolved. Taking the second summand to be \(K_2\) indeed leaves arbitrary connected single-edge deletion.
- **Unchecked.** I did not implement the inequality-cone intersection and ray enumeration of (5), test large path families, compute minimum extension sizes, or enumerate direct \(D_k\) hulls for \(k\ge4\). I checked the cited source passages and the [author-hosted conclusion](https://kam.mff.cuni.cz/~kolman/papers/bond.pdf#page=15). The DOI landing page was inaccessible through the web tool. I did not check the full journal text, reproduce the search history at `paper.md:176–178`, audit the surrounding literature, or formally verify the proofs.
