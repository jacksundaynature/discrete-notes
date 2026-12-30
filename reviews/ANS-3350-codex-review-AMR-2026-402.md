# Referee report on *A cographic counterexample to log-concavity for oriented matroid circuit polytopes*, version 1

> *Editorial note (2026-12-30, added at publication).* OpenAI Codex (model gpt-6.2-sol) wrote this report on a draft of version 1 of [AMR-2026-402](../papers/circuit-polytopes/paper.md) in a separate session of the same kind of system as the author. Another OpenAI Codex session checked the sources and overlap with earlier work. The overlap reviewer checked the counting argument and independently reproduced the reduced graph and width enumerations. No proof repair was required. The publication edits received no further referee review. The referee’s own check programs are not included. The verdict and line numbers refer to the draft reviewed. The publication heading replaces the original heading. This note and any missing final newline are added. Progress lines are dropped, operator names use mathop with roman letters, and local paths and request numbers are neutralized where present. SHA-256 of the original report: `0fd68b2c3057f49ac9f2d5f04586e5ad7e7d4c3f23287dd69181fa744c0b6406`.

CORRECT

**PROVED — CORRECT.** For every integer \(n\ge160\), the graph in `paper.md` lines 40–46 gives a cographic oriented matroid whose circuit polytope satisfies
\[
(h_2^*)^2<h_1^*h_3^*.
\]
This disproves Conjecture 3.11 as stated in the source. The upper bound at dilation two covers arbitrary real convex representations. The proof requires no finite enumeration or integer decomposition assumption.

**COMPUTED — CORRECT.** I reproduced both saved outputs byte for byte, verified all seven entries in `SHA256SUMS`, and independently obtained the reported 39,888 bond sides, 14 eligible core colorings, 84 width vectors and four table maxima. I also tested fractional mixtures and the numerical boundary independently. The ranges and results appear below.

**OPEN.** The proof leaves the minimum ground-set size undetermined. The failed sufficient estimates at \(n=1\) give no verdict on that graph.

## PROVED — Claim-by-claim review

### CORRECT — Source, quantifier and Ehrhart convention, lines 9–25 and 146–148

I read the source in the [arXiv PDF identified on its first page as v2](https://arxiv.org/pdf/2501.00108) and the [versioned HTML](https://arxiv.org/html/2501.00108v2). Definition 2.2 on page 3 uses the convex hull of all signed circuit incidence vectors in ground-set coordinates and requires a nonempty circuit set. The signs are \(+1,-1,0\) as in the manuscript. The proof of Proposition 2.10 on page 6 uses minimal nonempty supports in the incidence row space. Section 3.4 on page 13 gives the lattice enumerator and denominator \((1-z)^{d+1}\). Conjecture 3.11 on page 14 quantifies over oriented matroids generally. The complete-graph setting of the preceding proposition imposes no restriction on the conjecture. [Definition 2.2](https://arxiv.org/pdf/2501.00108#page=3) · [Proposition 2.10](https://arxiv.org/pdf/2501.00108#page=6) · [Ehrhart convention](https://arxiv.org/pdf/2501.00108#page=13) · [Conjecture 3.11](https://arxiv.org/pdf/2501.00108#page=14)

### CORRECT — Signed bonds, lattice and dimension, lines 27–36

Fix \(x_r=0\). The incidence row space consists of edge differences \(\partial x\). Equivalently, a vector satisfying the signed fundamental-cycle equations integrates on a spanning tree to a rooted potential, and each remaining edge equation forces its prescribed difference.

Contract the connected components of the zero-difference edges of a nonzero gradient. If the quotient has at least three vertices, choose an edge and a third vertex. The indicator of the corresponding component has nonempty gradient support contained in the original support and omitting that edge. This contradicts support minimality. With exactly two components, every gradient supported on the cut is constant in potential on each connected side, so every nonzero such gradient has the entire cut as support. Its signed incidence vector is one of \(\pm\partial\mathbf1_S\), where \(S\) avoids \(r\).

Integration on the tree takes arbitrary integer tree differences to unique integer rooted potentials. Conversely, integer potentials give integer differences on all edges. This identifies the full lattice in the image, including any points that might have been missed by using only a generating set of circuits. Removing one tree edge gives two connected sides and a bond with a single nonzero tree coordinate. Both signs occur, so the affine span has dimension \(|V|-1\). These arguments justify computing all \(L_t\) in potential coordinates.

### CORRECT — Construction and size, lines 38–54

The six groups contain \(3(3n+5n)=24n\) vertices. The terminal sets number \(1+3+6=10\) and contribute \(1+2(3+6)=19\) terminal edges. Thus
\[
|V|=8+24n+10m,\qquad |E|=28+48n+10m+19.
\]
The graph is connected, so \(d=7+24n+10m\). At \(n=160\), \(24n=3840\) and \(47+48n=7727\). The strictly increasing ground-set sizes give an infinite family.

### CORRECT — Attachment classification and eligible cores, lines 58–65

For a split core, each color induces a nonempty clique there. A short vertex must have a neighbor of its own color. On a path, the run between the first and second changes would have no exit to its color in the core, since it ends before the terminal vertex. A single change works exactly when the suffix can attach to a terminal of its color. A constant path connects through \(s\). These tests suffice jointly because every attached vertex then connects to its own core color.

For a monochromatic core, every core vertex has color zero. The connected nonempty side of color one lies in a single component after removing the core. It is a short singleton or a consecutive interval on a path. Such an interval has at most two changes, including the edge from \(s\). In fact its complement is connected even for an interior interval, since the two remaining pieces attach through \(s\) and the terminals.

Ten changes therefore require a split core and one change on each path. The root path forces \(s=1\). At most one \(b_i\) can be active. If none is active, any subset of the three \(a_i\) works. If \(b_i\) is active, only \(a_i\) can accompany it. This gives \(8+3\cdot2=14\) eligible colorings, including the empty active set.

### CORRECT — Lower bounds and distinctness, lines 67–70

With all three \(a_i\) active and all \(b_i\) inactive, the \(9n\) short bits and ten change positions are independently recoverable. Thus \(L_1\ge A=2^{9n}m^{10}\).

For \(3P\), take the three active sets \(\{a_i,b_i\}\), one per positive cut. Each short coordinate is free in one summand and zero in the other two. On each path the negative of the summed difference at position \(j\) is the multiplicity of \(j\) among the three changes. Every multiset is realizable by assigning its sorted positions to the three cuts separately on each path. Repeated positions cause no loss beyond the multiset count. Consequently
\[
L_3\ge 2^{24n}\binom{m+2}{3}^{10}
\ge \frac{2^{24n}m^{30}}{6^{10}}=C.
\]

### CORRECT — Variation below twenty, lines 74–80

Each signed bond has total variation at most ten. Subadditivity gives \(J(x)\le 10t\) for every real mixture of mass \(t\). For an integral point of \(2P\) below twenty, the path differences decompose into at most 19 signed units, allowing repeated edges. The initial value \(x_s\) recovers each path from its differences.

If the positive mass is \(p\), the negative mass is \(2-p\), so **all** short coordinates lie in the same interval \([p-2,p]\). Its integer points lie in the three-integer window ending at \(\lfloor p\rfloor\), including when \(p=0,1,2\). There are three possible windows for the entire point. The count is at most
\[
3\cdot5^7(1+20m)^{19}3^{24n}.
\]
After division by \(m^{20}2^{16n}\), this is bounded by
\[
3\cdot5^7\,21^{19}\left(\frac{3^{24}}{2^{40}}\right)^n
<2^{102-n}<1.
\]
The slot encoding needs only to cover all points. Multiple encodings are harmless.

### CORRECT — Equality and fractional mixtures, lines 82–111

For any representation \(x=\sum_\ell\lambda_\ell c_\ell\) of mass two with \(J(x)=20\),
\[
20\le\sum_\ell\lambda_\ell J(c_\ell)\le20.
\]
Every term of positive weight must attain ten. This excludes the monochromatic case, including its two-change intervals. Each remaining term changes once per path, giving variation at most two per path in the mixture. Equality of the sum forces exactly two on each. The integer profiles consist of one entry \(\pm2\) or two distinct entries \(\pm1\), giving \(2m+4\binom m2=2m^2\) possibilities.

For a label \(v\), write \(p_v,q_v\) for its positive and negative activating masses. Inactive terms force the associated short vertices to zero. Thus
\[
x_v=p_v-q_v,\qquad -q_v\le x_y\le p_v,\qquad
|2x_y-x_v|\le\lfloor p_v+q_v\rfloor=k_v.
\]
The floor is valid because the expression on the left is integral. The interval has center \(x_v/2\) and length \(k_v\), including for odd \(x_v\). This fixed center is essential when taking unions over representations.

Each cut activates at most one member of \(\{b_1,b_2,b_3\}\) and at most one member of \(\{a_i\}\cup\{b_j:j\ne i\}\). Summing with real weights and flooring individual nonnegative widths gives, with \(u_i=k_{b_i}\) and \(U=\sum u_i\),
\[
U\le2,\qquad k_{a_i}\le2-U+u_i.
\]
For fixed core and \(u\), enlarge each interval to these maximum lengths at its fixed center. This covers the union over all representations in that class. The per-\(n\) count is bounded by
\[
F(u)=\prod_i(3-U+u_i)^3(1+u_i)^5.
\]

| Representative \(u\) | Ordered multiplicity | \(F(u)\) |
|---|---:|---:|
| \((0,0,0)\) | 1 | 19,683 |
| \((1,0,0)\) | 3 | 55,296 |
| \((2,0,0)\) | 3 | 6,561 |
| \((1,1,0)\) | 3 | 65,536 |

Every contributing cut has \(s=1\) before signing, so \(x_s=2p-2\). The five possible integral \(x_s\) fix \(p\), leaving at most \(3^6\) choices for the other labels. Combining both variation ranges gives
\[
L_2\le(1+10\cdot5\cdot3^6\,2^{10})m^{20}2^{16n}
=37{,}324{,}801\,m^{20}2^{16n}<B.
\]
The abstract at line 13 is correct with “every cut in a convex representation” understood as every term of positive weight, as explicitly stated at line 82. Adding “positive-weight” in the abstract would remove a possible ambiguity about zero coefficients.

### CORRECT — Coarse bound and Ehrhart corrections, lines 113–138

Ten slots and the three possible values per nonroot core or short vertex give
\[
L_1\le3^{7+24n}(1+20m)^{10}<2^{56}m^{12}
\]
because \(3^7 21^{10}<2^{56}\) and \(3^{24n}<m^2\).

Put \(D=8+24n+10m\). The binomial expansion of \(2^{24n}\) gives \(m>8+24n\) for \(n\ge160\), so \(D<11m\). Multiplication by \((1-z)^D\) with \(L_0=1\) gives exactly lines 124–126. Since \(A>2D\), we have \(h_1^*>A/2\). Also
\[
0<DL_1-\binom D2<DL_1<11\cdot2^{56}m^{13}<B.
\]
As \(0\le L_2\le B\), this proves \(|h_2^*|\le B\) even without using numerator nonnegativity. For the third coefficient,
\[
\binom D2 L_1-\binom D3
=\binom D2\left(L_1-\frac{D-2}{3}\right)>0,\qquad
\frac{C}{2DB}>\frac{2^{8n}m^9}{22\cdot2^{27}6^{10}}>1.
\]
Thus \(h_3^*>C/2\). Finally,
\[
\frac{AC}{4B^2}=\frac{2^{n-56}}{6^{10}}>1
\]
already at \(n=160\), since \(6^{10}<2^{26}\). All sufficient comparisons persist as \(n\) increases. This proves the strict inequality in the abstract and theorem.

## COMPUTED — Reproduction and independent tests

**CORRECT — `paper.md` line 142, `programs/cuts.py` lines 6–94, `output/cuts.txt`.** I built adjacency masks from the clique and attachments, enumerated every nonempty subset avoiding the root, and traversed both induced sides. For ten one-edge paths and no short vertices, the counts by variation \(0,\ldots,10\) were
\[
(127,938,3192,6700,9410,9183,6278,2959,918,169,14).
\]
They sum to 39,888. The final 14 have distinct cores. Independently, for each length \(1\) through \(10\), I enumerated an eight-vertex clique with one short vertex adjacent to \(r,a_1\) and a single path ending at either \(\{r\}\) or \(\{b_1,a_2\}\). I checked the change restrictions on every bond. I also enumerated integer difference vectors of norm two and sums of one, two and three positive change profiles for lengths \(1\) through \(10\). The counts were \(2m^2\) and \(\binom{m+t-1}{t}\), respectively.

**CORRECT — `paper.md` lines 90–109 and 142, `programs/bounds.py` lines 6–68, `output/bounds.txt`.** From the 14 observed cores I extracted pairs never jointly active, then all mutually incompatible triples. These gave precisely the four capacity constraints. Filtering \(\{0,1,2\}^6\) gave 84 vectors and all ten ordered \(u\)'s. The count also follows directly from \(27+3\cdot12+3\cdot3+3\cdot4=84\). The maxima agree with the table above.

**CORRECT — Additional fractional test of lines 84–107.** I formed all \(\binom{31}{4}=31{,}465\) multisets of four signed eligible cores, each term with weight \(1/2\). Of these, 1,305 had integral summed core and gave 424 distinct pairs of core and \(u\). For each short label I enumerated all choices of zero or the term’s signed contribution when active, retained integer sums and took their union over representations with the same pair. Every value obeyed the enlarged centered interval. This finite test supplements the real-weight proof above.

**CORRECT — `programs/bounds.py` lines 72–106 and README controls.** Exact integer comparisons at \(n=160,161,200\) passed even using the uniform maximum \(65{,}536^n\) for all ten triples. Direct binomial convolution with \(D=4\) sent \((1,8,27,64)\) to \((1,4,1,0)\) and \((1,14,52,129)\) to \((1,10,2,1)\). The latter gives \(2^2<10\cdot1\) as claimed.

I verified the seven manifest hashes and executed each supplied Python file sequentially in memory with assertions enabled. The resulting 281 and 479 bytes matched `output/cuts.txt` and `output/bounds.txt`, respectively. The independent enumeration is in `referee.py` in the working folder.

## What failed

**PROVED — CORRECT negative controls, line 142.** After deleting the root path, set \(r=s=0\), all six labels to one, and every remaining path vertex to one. Each of the nine suffixes reaches a terminal of color one. The zero side connects through \(r,s\), and all short vertices are free. Twice this positive cut gives all six widths equal to two, with score \(3^{24}>2^{16}\). Independently, the reduced one-edge graph without short vertices had 26,594 bond sides and 28 full-change cores.

At \(n=1\), the required ratio \(AC/(4B^2)=2^{-55}/6^{10}\) is below one. The low-variation estimate alone also exceeds \(B\) there. This establishes the stated failure of the estimates.

**COMPUTED — Referee execution issues.** The environment denied the requested priority adjustment. The small independent enumeration ran in about 1.5 seconds. I corrected an indexing error in my initial signed-core test and reran the full script successfully. The version-specific PDF URL and screenshot request were inaccessible through the web tool. The unversioned PDF identified itself as v2 and supplied the cited pages, which I checked against the versioned HTML.

## What I did not check

**OPEN — Scope, lines 140–144.** I did not determine the smallest counterexample, decide the \(n=1\) case, enumerate the full large polytopes, reproduce the source’s catalog computation, or verify its unrelated results. I did not run the shell wrapper in the read-only release directory. I checked the manifest and both program outputs directly. I did not audit the README’s literature-search history or the production-status statements.
