# ANS-912: Referee report on AMR-2026-131

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about the first text of [AMR-2026-131](../papers/cover-time-equal-after-edge/paper.md), which was not published; line numbers and hashes refer to that text. The changes made afterwards are listed in Section 6 of the paper and were not reviewed. The programs of the reviewer are not included. In the title the number of the request was replaced by that of the report; nothing else was changed. SHA-256 of the original report: `376cd2c08ea9594a198bee7237de8d9e0a9e5a4cab9ca8c80c4cd483a1112e4b`.

**Verdict: CORRECT for both theorems and the 12-vertex counterexample.** The path on 15 vertices with the edge \(\{6,8\}\) inserted has expected cover time \(245\) from vertex \(7\) in both graphs. In each graph, \(7\) is the unique maximizing start. This disproves both of Si’s conjectures. The infinite family and the 12-vertex example disprove the fixed-start conjecture.

**Section 4 has a reproducibility GAP and a minor counting qualification.** I recovered the four candidate logs outside the frozen release and independently recomputed all 215 comparisons exactly. The frozen release omits those inputs. Its path count is correct, but it retains some reflection-equivalent triples.

I verified all 22 entries of the frozen manifest. Its SHA-256 begins `93d979d9`. Line numbers below refer to the frozen `paper.md` or to the named program, counting from 1. I made no changes to the frozen files.

## 1. Source, definitions and scope

**CORRECT — lines 9, 13–17, 19, 27, 29 and 102.** The latest version listed in the arXiv submission history at review was **v1**, submitted 19 August 2026. The source is Ian Meng Si, *Nonlocality of Cover-Time Changes Under Edge Addition*. [Version history](https://arxiv.org/abs/2608.27474) · [Version 1 PDF](https://arxiv.org/pdf/2608.27474v1)

Here are the relevant passages verbatim, with line wrapping removed and mathematical typesetting restored.

> The cover time of a finite graph is the first time at which a random walk has visited every vertex.

> Let \(G=(V,E)\) be a finite connected simple undirected graph, let \(uv\notin E\), and write \(G^+=G+uv\). For a start \(s\), set
> \[
> \tag{1.1}t_{\rm cov}(G,s)=\mathbb E_s\tau_{\rm cov},\qquad
> \delta_s(G;uv)=t_{\rm cov}(G^+,s)-t_{\rm cov}(G,s).
> \]

The abstract specifies “the expected cover time of simple random walk”. Section 2.1 gives the time convention explicitly.

> For each nonempty \(S\subseteq V\setminus\{s\}\), define
> \[
> T_S=\inf\{t\geq0:X_t\in S\},\qquad H_s(S)=\mathbb E_sT_S.
> \]

The start counts at time zero. Coverage ends upon visiting the last unseen vertex. There is no subsequent return to the start. The visited-set equation (6.4) gives each neighbor probability \(1/d_x\) and sets \(C_G(x,V)=0\). [Si, pp. 1–3 and 24–25](https://arxiv.org/pdf/2608.27474v1#page=1)

The worst-start definition at the beginning of §6 and the two conjectures read as follows.

> For completeness, write
> \[
> C=\max_x t_{\rm cov}(G,x),\qquad g_x=C-t_{\rm cov}(G,x)\geq0.
> \]

> The unit-conductance equality questions remain open.
>
> **Conjecture 6.2 (fixed-start strict nonequality).** For every connected finite simple graph, every genuine nonedge \(uv\), and every start \(s\),
> \[
> \tag{6.2}t_{\rm cov}(G+uv,s)\ne t_{\rm cov}(G,s).
> \]
>
> **Conjecture 6.3 (worst-start strict nonequality).** Under the same hypotheses,
> \[
> \tag{6.3}t_{\rm cov}(G+uv)\ne t_{\rm cov}(G).
> \]

Equation (6.1) takes the maximum of the expected times separately in each graph. The paper also considers “Give the new edge conductance \(\lambda\geq0\)” in its interpolation discussion. The conjectures concern \(\lambda=1\). [Si, p. 2](https://arxiv.org/pdf/2608.27474v1#page=2) · [Si, §6, p. 24](https://arxiv.org/pdf/2608.27474v1#page=24)

All examples meet these hypotheses. The original graphs are finite connected simple undirected trees. The inserted pair is at distance two in each original graph, and its endpoints are distinct. All edges have conductance one. Each fixed-start comparison uses the same vertex in both graphs. Theorem 2 checks the two maxima separately, as required even when a maximizing vertex might move.

## 2. Theorem 1 — CORRECT, PROVED

### Lines 19–27 — construction and statement

The tree has \(2R+\ell+1\) vertices and \(2R+\ell\) edges. For \(\ell=0\) the third leg is empty, \(s=c\), and \(c\) has degree two. The edge \(a_1b_1\) closes a triangle and leaves both outlying paths intact. The assumption \(R\geq2\) ensures that the two far ends lie beyond this triangle.

### Lines 33–37 — decomposition and symmetry

On the third leg, the mean time to hit \(c\) from distance \(i\) is \(i(2\ell-i)\). This solves the second-difference equation with value zero at \(c\) and reflection at the leaf. Its values at \(\ell\) and \(1\) are \(\ell^2\) and \(2\ell-1\) when the leg exists. For \(\ell=0\), arrival at \(c\) occurs at time zero and the third leg is already covered.

At first arrival at \(c\), the entire third leg has been visited. From that moment let \(\sigma\) denote the first hitting time of \(\{a_R,b_R\}\). On the event \(X_\sigma=a_R\), the walk has visited every \(a_j\), since \(a_2,\ldots,a_R\) are accessible only through \(a_1\). Every subsequent route from \(a_R\) to \(b_R\) visits all the \(b_j\). The edge \(a_1b_1\) can bypass \(c\), but the walk has already visited \(c\). Interchanging \(a\) and \(b\) proves the other case.

The phrase “By the symmetry … we may assume it is at \(a_R\)” is valid. More explicitly, the strong Markov property gives the conditional expected remaining time \(H(a_R,b_R)\) on one event and \(H(b_R,a_R)\) on the other. The graph automorphism makes these equal. This argument requires no independence between \(\sigma\) and the endpoint first reached. Thus
\[
t_{\rm cov}(G,s)=\ell^2+\mathbb E_c\sigma+H(a_R,b_R).
\]

### Lines 39–43 — crossing term

For unit conductances, the commute identity gives
\[
H(a_R,b_R)+H(b_R,a_R)=2|E|\,R_{\rm eff}(a_R,b_R).
\]
The same automorphism halves the commute time. The third leg carries no current between the two terminals. The original resistance is \(2R\). In the new graph the two paths of lengths \(1\) and \(2\) between \(a_1,b_1\) are in parallel, so their resistance is \(2/3\). Hence
\[
\begin{aligned}
H_{\rm old}&=(2R+\ell)2R,\\
H_{\rm new}&=(2R+\ell+1)(2R-4/3),\\
H_{\rm new}-H_{\rm old}&=-\frac{2R+4\ell+4}{3}.
\end{aligned}
\]
All factors, including the extra edge in the new graph, are correct.

### Lines 45–49 — equation at the center

For \(\ell>0\), first-step conditioning gives
\[
3h_0=3+2h_1+(2\ell-1)+h_0.
\]
For \(\ell=0\), it gives \(2h_0=2+2h_1\). Both yield \(h_0-h_1=\ell+1\). The reference to \(c_1\) on line 45 applies only when \(\ell>0\). Adding those three words would make the boundary case explicit.

### Lines 51–55 — leg equations, including \(R=2\)

Before insertion, the equation \(2h_j=2+h_{j-1}+h_{j+1}\), with boundary values \(h_0,0\), gives
\[
h_j=h_0(1-j/R)+j(R-j).
\]
Therefore \(h_0/R-(R-1)=\ell+1\), or \(h_0=R^2+\ell R\).

After insertion, put \(r=R-1\). The length-\(r\) interval from \(a_1\) to \(a_R\) gives \(h_1-h_2=h_1/r-(r-1)\). At \(a_1\), the neighbor \(b_1\) has value \(h_1\), so
\[
3h_1=3+h_0+h_1+h_2,\qquad h_1-h_2=3+h_0-h_1=\ell+4.
\]
Consequently \(h_1=r(r+3+\ell)\) and \(h_0=R^2+\ell R+R-1\).

When \(R=2\), \(r=1\), \(h_2=0\) and the interval equation is an identity. The equation at \(a_1\) directly gives \(h_1=\ell+4\), hence \(h_0=2\ell+5\), against \(2\ell+4\) before insertion. This also covers the joint boundary \((R,\ell)=(2,0)\), where the two cover times are \(20\) and \(55/3\).

### Lines 57–59 and 21–27 — summation and signs

Adding the three terms gives
\[
t_{\rm old}=\ell^2+3\ell R+5R^2,\qquad
t_{\rm new}-t_{\rm old}=R-1-\frac{2R+4\ell+4}{3}
=\frac{R-7-4\ell}{3}.
\]
The sign claims follow. For \(R=4\ell+7\) the orders are \(9\ell+15\), so these are infinitely many distinct orders. Theorem 1 disproves Conjecture 6.2.

## 3. Theorem 2 — CORRECT, PROVED and independently COMPUTED

### Lines 63–70 — all starts

I wrote and ran `walk.py` before opening the authors’ implementations. It uses rational arithmetic throughout. For every connected visited set \(S\) reached from a singleton, I solved for the expected remaining times \(f_S(v)\) by eliminating a vertex of minimum current row size and back-substituting. I checked each result against every original equation:
\[
d_v f_S(v)-\sum_{\substack{w\sim v\\w\in S}}f_S(w)
=d_v+\sum_{\substack{w\sim v\\w\notin S}}f_{S\cup\{w\}}(w),
\qquad f_V=0.
\]
The coefficient matrix is positive definite because extending a vector by zero off \(S\) gives the graph Dirichlet energy, which vanishes only for the zero vector. The computation reached 120 visited sets before insertion and 169 after insertion. I used center \(0\) and two outward legs in the program, then translated to the paper’s \(0,\ldots,14\) numbering.

| Start | \(P_{15}\) | \(P_{15}+\{6,8\}\) |
|---:|---:|---:|
| 0 | 196 | \(385/2\) |
| 1 | 209 | \(1443/7\) |
| 2 | 220 | \(3049/14\) |
| 3 | 229 | \(1592/7\) |
| 4 | 236 | \(3291/14\) |
| 5 | 241 | \(1685/7\) |
| 6 | 244 | \(3421/14\) |
| 7 | 245 | \(245\) |
| 8 | 244 | \(3421/14\) |
| 9 | 241 | \(1685/7\) |
| 10 | 236 | \(3291/14\) |
| 11 | 229 | \(1592/7\) |
| 12 | 220 | \(3049/14\) |
| 13 | 209 | \(1443/7\) |
| 14 | 196 | \(385/2\) |

Every entry agrees with lines 65–68. The runner-up after insertion is \(3421/14=245-9/14\). Both maxima are uniquely attained at 7.

### Short proof of the whole table without a program

The path row is immediate from Si’s Theorem 5.3, or from the first endpoint time \(s(14-s)\) followed by a crossing of mean \(196\). The chorded row needs one correction for possibly missing the center. [Si, Theorem 5.3, pp. 23–24](https://arxiv.org/pdf/2608.27474v1#page=23)

Write \(j=|s-7|\). For \(1\le j\le R\) on the chorded path with arms of length \(R\), the mean time to see the first far end is
\[
h_j=(R-j)(R+j+1)
\]
by the interval equations in Theorem 1 with \(\ell=0\). The mean crossing to the other end is \((2R+1)(2R-4/3)\). On seeing both ends, the only vertex possibly missing is \(c\).

Let \(p_j\) be the probability of seeing both ends before \(c\). The probability of getting from \(a_j\) to \(a_R\) before \(c\) is *not* by itself the needed factor, since the walk can cross the chord. Instead, the probability of hitting **either** far end before \(c\) is \(j/R\). This follows from the harmonic function with values \(0\) at \(c\), \(1\) at both ends and \(i/R\) at depth \(i\) on either leg. From \(a_R\), the probability of hitting \(b_R\) before \(c\) is \(1/(3R-1)\). Indeed, if its harmonic values at \(a_1,b_1\) are \(A,B\), the reflecting \(a\)-tail gives \(2A=B\), while
\[
2B-A+\frac{B-1}{R-1}=0.
\]
Thus \(p_j=j/[R(3R-1)]\). If \(c\) is still missing, the mean extra time is \((R-1)^2+2R=R^2+1\). The first term is the return to depth one, and the second follows by first-step conditioning at the two symmetric depth-one vertices.

At \(R=7\) this gives
\[
t_{\rm new}(s)=190+(7-j)(8+j)+\frac{5j}{14}
=246-j^2-\frac{9j}{14},\qquad 1\le j\le7.
\]
This is strictly decreasing in \(j\) and is already below \(245\) at \(j=1\). Theorem 1 gives \(245\) at \(j=0\). This proves the maximum comparison independently of the exact programs and explains why counting just the two ends would give erroneous off-center values.

### Line 72 and line 90 — COMPUTED controls

I also recomputed the 22 parameter pairs in `family.py:10–17` with my independent solver. Both formulas held throughout. For \(\ell=0,1,2\) the tested \(R\)'s were \(2,3,4,4\ell+6,4\ell+7,4\ell+8\), and for \(\ell=3\) they were \(2,18,19,20\).

| \((\ell,R)\) | Common value at \(s\) | Old maximum | New maximum |
|---|---:|---:|---:|
| \((0,7)\) | 245 | 245 | 245 |
| \((1,11)\) | 639 | \(24965/39\) | \(22434/35\) |
| \((2,15)\) | 1219 | \(395237/323\) | \(582081/475\) |
| \((3,19)\) | 1985 | \(548782/275\) | \(129892/65\) |

The specified start is below both maxima for each positive \(\ell\) in this table. The statement about knowing only one example is a report of search experience.

**Negative control.** On \(P_{13}\) with \(\{5,7\}\) inserted, the maxima and the center values were \(180\) and \(539/3\), a change of \(-1/3\). I also obtained \((10,9,9,9)\) and \((142/15,148/15,148/15,17/3)\) for the star and its leaf chord, matching Si’s §6 example. This control exercises a change of maximizing start. [Si, p. 24](https://arxiv.org/pdf/2608.27474v1#page=24)

## 4. The 12-vertex tree — CORRECT, line 76, COMPUTED and PROVED

My exact vectors in the paper’s vertex numbering are as follows.

| Start | Tree | Tree \(+\{0,4\}\) |
|---:|---:|---:|
| 0 | \(163903/1197\) | \(215939186/1621477\) |
| 1 | \(163601/1197\) | \(52390/391\) |
| 2 | \(54100/399\) | \(211562825/1621477\) |
| 3 | \(162217/1197\) | \(637565239/4864431\) |
| 4 | \(53635/399\) | \(647774804/4864431\) |
| 5 | \(158303/1197\) | \(203943510/1621477\) |
| 6 | \(1189/9\) | \(96362/759\) |
| 7 | \(155815/1197\) | \(209709857/1621477\) |
| 8 | \(151912/1197\) | \(193081241/1621477\) |
| 9 | \(148331/1197\) | \(600755476/4864431\) |
| 10 | \(837/7\) | \(598582/5423\) |
| 11 | \(347/3\) | \(347/3\) |

The maxima are \(163903/1197\) at 0 and \(52390/391\) at 1. The example refutes only the fixed-start conjecture.

### Hand verification of the equality

From 11 the mean time to 4 is \(9\). The subsequent mean time from 4 to 0 is \(16\) in the tree and \(6\) after insertion. For the latter, the equations for hitting 0 are \(h_1=1+h_4/2\) and \(3h_4=3+h_1+h_4+5\), since returning from 7 to 4 takes mean \(5\).

Starting at 0, let \(U\) be the time to visit both 6 and 10. The following entries are ordinary hitting-time means.

| Graph | \(H_0(6)\) | \(H_0(10)\) | \(H_0(\{6,10\})\) | \(\mathbb E_0 U\) |
|---|---:|---:|---:|---:|
| Tree | 40 | 72 | \(64/3\) | \(272/3\) |
| With chord | 44 | 80 | \(24\) | \(100\) |

For a target down a pendant leg, a step across a bridge toward the target has mean \(2e+1\), where \(e\) counts the edges on the departure side after cutting the bridge. This follows from the commute identity on that side with the bridge restored and its far endpoint made a leaf. Summing gives the first two columns. For the two-target column, eliminate the length-2 and length-4 legs at 0. The coefficient is \(1/2+1/4\), and the right side is \(2+4+2m\), where the remaining attached component has \(m=5\) or \(6\) edges. Its contribution \(2m\) follows by summing the hitting equations over that component. The last column follows from \(\max(X,Y)=X+Y-\min(X,Y)\).

The tree total is \(9+16+272/3=347/3\). The chorded total so far is \(9+6+100=115\). Vertex 1 may still be missing. Starting at 4, the chance of reaching 0 before 1 is \(1/2\) by symmetry of the two exits from 4. From 0, the conductances toward the three absorbing targets \(1,6,10\) are \(3/2,1/2,1/4\). They are the conductances of disjoint branches meeting at 0, so dividing each by their sum gives the first-target probabilities. After reaching one far end the walk must return through 0 to reach either remaining target. Thus the orders \(6,10,1\) and \(10,6,1\) have probabilities \((2/9)(1/7)\) and \((1/9)(1/4)\) from 0.

For hitting 1, the triangle equations are \(2h_0=14+h_4,\ 2h_4=8+h_0\), giving \(h_0=12\). Hence \(H_6(1)=16\) and \(H_{10}(1)=28\). The extra expectation is
\[
\frac12\left(\frac29\frac17\,28+\frac19\frac14\,16\right)=\frac23.
\]
This yields \(115+2/3=347/3\) after insertion as claimed.

## 5. Section 4 — enumeration and reproducibility

### Line 82 — CORRECT, floating-point census

`graphs9.c:14–25,27–33` generates all unlabeled graphs through order eight, including disconnected graphs at the intermediate stages. At each stage any graph can be obtained by deleting a maximum-degree vertex, relabeling the remainder to its representative and adjoining that vertex with its old neighborhood. The degree test permits ties. Degree-sorted permutations and the minimum adjacency encoding give an isomorphism invariant that identifies only isomorphic graphs.

At order nine the program keeps connected extensions with the last vertex of maximum degree. It retains duplicates and tries every unordered missing edge, every start, and the two maxima. The two residue classes in the candidate logs together cover the full parent list. My count-only build of the supplied generator, skipping the cover-time solves, reproduced **12,346** order-eight parents, **565,647** connected order-nine extensions and **10,227,088** graph–nonedge pairs. The reported minimum \(1.044\times10^{-9}\) rounds as stated. I checked the logs and recomputed the near cases below. I did not rerun the full nine-vertex floating-point solve.

### Line 83 — CORRECT, floating-point census

`treesgen.py:2–20` attaches a leaf at each vertex of every preceding representative. Deleting a leaf proves exhaustiveness by induction. Peeling to the center or two centers and taking the maximum rooted parenthesis encoding gives a complete unrooted tree invariant. I reran the generator and obtained \(23,47,106,235,551,1301,3159\) trees in orders \(8,\ldots,14\). Each has \(\binom{n-1}{2}\) missing edges, giving **378,763** pairs.

`treescan.c:6–12,15–19` implements the visited-set equations and compares both kinds of cover time. The equality at line 5 of `output/treescan.txt` is the labeled example on paper line 76.

**GAP in portable reproduction, `treescan.c:14`.** The line contains `int ok=scanf("%d",&m)==1; if(!ok||m!=last){...last=m;}`. At EOF the automatic variable `m` has no assigned value on that iteration, yet `last=m` reads it. Move the assignment behind `if(!ok)break;` or initialize `m` before the scan. The final group is printed before that assignment. The frozen totals and independent candidate checks agree.

### Line 84 — CORRECT coverage, GAP in the meaning of “up to reflection”

`pathscan.c:41–47` takes \(N=2,\ldots,165\) edges, hence 3–166 vertices. For a chord \(a<b\) it takes \(b-a\ge2\), \(a\ge1\), and either \(b=N\) or \(a\le N-b\). Reflection supplies the omitted orientations. The omitted end-to-end chord gives a cycle with strictly smaller cover time for every start by Si’s Theorem 5.3. [Si, pp. 23–24](https://arxiv.org/pdf/2608.27474v1#page=23)

I obtain the paper’s count
\[
\sum_{N=2}^{165}(N+1)
\left[N-2+\sum_{a=1}^{\lfloor(N-2)/2\rfloor}(N-2a-1)\right]
=47,250,409.
\]
The code reduces **chords** by reflection, then takes **all** starts. For example, \((N,a,b,s)=(4,1,3,0)\) and \((4,1,3,4)\) are both tested and are reflections of each other. If “up to reflection” means one representative of each triple orbit, that reading is **WRONG**. Replace it with “one orientation per chord up to reflection, all starts retained.” The column heading counts pairs in the other rows and triples here, as the cell itself explains.

The recurrence in `pathscan.c:8–40` and `pathedge.py:4–71` accounts for the possibility of uncovered cycle vertices. After a junction is reached, the remaining interior arc is an interval, and the flags record which pendant ends have been seen. From a visited interval of width \(w\), the mean time to extend it from a boundary is \(w\), with adjacent-side probability \(w/(w+1)\). These are the coefficients in `inner`. With one tail the two copies of the junction coincide. With two tails the direct edge couples the junction equations. A previously covered tail contributes \(2a\) for a length-\(a\) return excursion, while an unseen end requires the extra boundary value until the tail is covered. The one-vertex interval case stops immediately when the other targets have been covered. The code implements these distinctions.

### Lines 78, 86 and 90 — CORRECT numerical results, GAP in the frozen rerun instructions

The relative difference uses the original expected time as denominator, and the original maximum for the worst-start comparison. `graphs9.c:32–33` and `treescan.c:18–19` use \(10^{-10}\). `small_cases.sh:7` invokes `pathscan` with \(10^{-7}\), so its output includes near misses. Filtering the supplied path output at \(10^{-10}\) leaves the two comparisons for \(N=14,a=6,b=8\). The smallest absolute relative difference among its other printed fixed-start candidates is \(6.83\times10^{-9}\).

**GAP.** Line 86 says “215 in all, were computed again in exact arithmetic”. `recheck.py:14–30` expects `n0.txt`, `n1.txt`, `nt.txt`, `np.txt`. These are absent from the frozen manifest. `small_cases.sh:4–7` runs a single nine-vertex part, keeps the tighter graph and tree cutoffs, and writes differently named files. It never invokes `recheck.py`. `output/recheck.txt` contains the summary. To make the claim reproducible from the release, include the four logs or a script generating them with the advertised cutoffs, then invoke the exact checker. The existing large search script also writes into `output/`.

**COMPUTED independently.** I found the four raw logs in the adjacent working materials and used my own parser and rational solver. For the long paths I used inclusion–exclusion on the two leaves and the interior of the long arc between the chord endpoints. Covering these targets forces coverage of both tails and junctions. For each hitting problem I retained the targets, junctions, endpoints and start. Eliminating a path segment of length \(k\) between retained vertices \(x,y\) contributes \((h_x-h_y)/k\) to the left side and \(k\) to the right side at \(x\), by the quadratic solution on the segment. This also handles the chord as a length-one segment.

| Logged comparisons | Fixed start | Worst start | Exact fixed equalities | Exact worst equalities |
|---|---:|---:|---:|---:|
| 9 vertices, two parts | \(80+53\) | \(12+2\) | 0 | 0 |
| Trees | 49 | 1 | 1 | 0 |
| Paths | 17 | 1 | 1 | 1 |
| **Total** | **199** | **16** | **2** | **1** |

The three equalities are precisely the 12-vertex start 11 and the 15-vertex start 7 and maximum. The 215 count is a count of comparisons, with a fixed and worst comparison sometimes belonging to the same insertion. These exact checks establish the outcomes for the supplied candidates. Completeness of the floating-point filter remains numerical.

I also reran the earlier eight-vertex search from the available scouting source. It reported **360,793** graph–nonedge pairs, zero fixed and worst matches at \(10^{-10}\), and respective minimum relative differences \(1.548\times10^{-8}\) and \(5.940\times10^{-7}\). This is a separate numerical check. The eight-vertex driver is absent from the frozen programs.

**HEURISTIC.** The suggested minimum orders on line 86 are reasonable descriptions of the search evidence. The examples prove upper bounds 12 and 15. Si’s Theorem 6.4 supplies the cited exclusions through seven vertices and for trees of orders eight and nine. The floating-point exclusions at eight and nine for general graphs do not prove a lower bound of ten. [Si, Theorem 6.4, p. 25](https://arxiv.org/pdf/2608.27474v1#page=25)

## 6. Checks and prior work

**Lines 90–94 — CORRECT.** `visited_sets.py:6–36` clears denominators and uses fraction-free elimination. `inclusion_exclusion.py:4–25` solves grounded hitting problems by rational elimination and sums them with alternating signs. The latter includes sets containing the start, whose contribution is zero. The two programs use distinct methods and implementations. The visited-set recurrence and hitting-set inclusion–exclusion already appear in Si’s equations (6.4) and (2.1). The path formula and cycle exclusion are immediate from Si’s Theorem 5.3. The equality results require additional evaluation. Theorem 5.1 of Si concerns two pendant insertion endpoints, whereas \(a_1,b_1\) here each have degree two before insertion. Theorem 4.1 gives a target-wise response formula. Neither theorem directly yields these counterexamples. Once the two starting-value formulas in this report are established, the infinite family follows by solving one linear equation. [Si, §§2, 4–6](https://arxiv.org/pdf/2608.27474v1)

**Line 96 — limited prior-work check.** I searched on **26 December 2026 JST**, with the final source check at **13:30:59 JST**. The following describes the scope of the search. I make no novelty claim.

- **Citing papers.** I searched the exact source title, arXiv identifier, Si’s name, edge insertion/addition, cover-time equality, counterexamples and the two conjectures. I located *How Hard Is It to Compute Cover Time?*, which cites Si as [15] in its discussion of killed walks and exact edge-addition calculations. Those passages concern computational complexity and the fixed-start response formula. I found no resolution there. The OpenAlex and Semantic Scholar citation API requests were inaccessible, so I could not establish a complete list of citing papers. [Citing paper, pp. 7, 20 and 24](https://arxiv.org/pdf/2610.38998)
- **DataCite — blocked in part.** The direct DataCite REST request failed at DNS resolution, and the web interface could not retrieve the API queries. I searched indexed DataCite Commons and Zenodo pages using the identifier, title, “cover time”, “edge addition”, Si, and the requested “He, Zixuan” author/topic combination. The returned records did not identify a solution. I could not verify a live DataCite result set or its completeness.
- **GitHub.** I searched the identifier across the seven requested repositories, supplemented by title and topic searches, local repository trees and issue searches including `unsolved-science`. The matching `open-math-agents` statement explicitly identifies Si’s **Theorem 4.1**. Its review issue links the accepted formalization and explains the known-result classification. I found no proof of either strict-nonequality conjecture or corresponding equality counterexample in the results inspected. The issue and statement establish the subject of that formalization. I did not independently establish the precise count of three merged entries on line 96. [Statement](https://github.com/lefttosolve2/open-math-agents/blob/cb59237ef5231486ec57f5569fe5e9530653c496/statements/arxiv-2608.27474.lean) · [Review issue](https://github.com/lefttosolve2/open-math-agents/issues/121906)

**Final disposition.** Theorem 1, Theorem 2 and the 12-vertex example are **CORRECT**. Both conjectures are false under the source’s exact conventions. The gaps concern reproduction of the exploratory searches and the precision of their description. The exact counterexamples and the proofs above establish the conclusions independently of those searches.