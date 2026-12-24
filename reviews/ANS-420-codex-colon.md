**REQ-420 — Referee report**

The priority results in the paper are **CORRECT**: the bridge decomposition preserves both (I) and (II), and Theorem 1.1, including stochastic domination and uniqueness of equality, follows.

The deletion argument in `NOTE2.md` contains an error. Corollary 5.1 is **WRONG**, already for a triangle. Its correct replacement is
\[
\boxed{\sum_y C(G-y)\ge N\,C(G)-1.}
\]
This repair preserves the stated structural conclusion about a smallest counterexample to (I), although the numerical bound in Corollary 5.2 needs an additional \(+1\).

Neither sufficient inequality requested in item 2 is proved or refuted here. Independent searches beyond eight vertices found no violation; their precise limits are recorded below.

Line references use these abbreviations:

- **P:** `PAPER.md`.
- **N:** `NOTE2.md`.
- **T:** `TreeColon.lean`.
- **D:** `DiamTwo.lean`.

No Lean process was run.

**1. Priority referee report: the paper**

| Claim | Lines | Verdict |
|---|---:|---|
| Exponential comparison, Lemma 2.1 | P46–54 | **CORRECT** |
| Consequences of (II), Lemma 2.2 | P58–60 | **CORRECT** |
| Harmonic merging inequality, Lemma 3.1(1) | P64–69 | **CORRECT** |
| Binomial inequality, Lemma 3.1(2) | P67–80 | **CORRECT** |
| Bridge reduction for (I) | P83–100 | **CORRECT** |
| Bridge reduction for (II) | P102–108 | **CORRECT** |
| Structural statements about pieces, Lemma 3.3 | P110–112 | **CORRECT** |
| Direct tree bound, Proposition 3.4 | P116–122 | **CORRECT** |
| Diameter-two rate bound and its product consequence | P126–136 | **CORRECT** |
| Induction proving the bounds in Theorem 1.1 | P140–142 | **CORRECT** |
| Equality: a bridge with neither endpoint a leaf | P144–146 | **CORRECT** |
| Equality: diameter at most two | P148–150 | **CORRECT** |
| Theorem 1.1 as stated | P24–29 | **CORRECT** |

These results do not depend on the erroneous deletion corollary in `NOTE2.md`.

**PROVED — verification of the distribution comparison.**

Conditional on an admissible occupation order, the holding times are independent exponentials with means \(1/A_k\). At each state, the next holding time is independent of the identity of the next occupied vertex; iterating this exponential-race property justifies conditioning on the whole order.

For the two-variable step of Lemma 2.1, write the means as
\[
a=\sqrt P\,e^s,\qquad b=\sqrt P\,e^{-s}.
\]
With \(w=t/\sqrt P\) and \(\delta=w\sinh s\), direct calculation gives
\[
\Pr(aZ_1+bZ_2>t)
=e^{-w\cosh s}\frac{\sinh(s+\delta)}{\sinh s}.
\]
Differentiating its logarithm with respect to \(s\) gives
\[
\frac{\delta\cosh\delta-\sinh\delta}
{\sinh(s+\delta)\sinh s}\ge0.
\]
Indeed, the numerator vanishes at \(\delta=0\), and its derivative is \(\delta\sinh\delta\ge0\). Continuity handles equal means.

Thus averaging two logarithmic means decreases the sum in stochastic order. Decreasing an individual mean does likewise, and adding independent variables preserves the comparison. The standard finite averaging characterization of weak majorization therefore yields Lemma 2.1 from the prefix-product assumptions.

For independent exponentials \(E_i\) of mean \(N\),
\[
\max_{1\le i\le N}E_i
\overset d=
\sum_{j=1}^{N}\frac Nj Z_j,
\]
where the \(Z_j\) are independent unit-mean exponentials. Condition (II) says that the product of the \(j\) largest conditional holding-time means is at most \(N^j/j!\). Lemma 2.1 applies to every order. Averaging over orders proves the stochastic comparison, and taking expectations gives (I).

**PROVED — verification of both bridge inequalities.**

Let \(xw\) be a bridge, with sides \(G_1\ni x\) and \(G_2\ni w\), having \(m_1,m_2\) vertices. The singleton-side cases are identities, so assume \(m_1,m_2\ge2\). Name the sides so that the occupation order starts in \(G_1\).

Every route into \(G_2\) crosses \(xw\). Consequently, \(x\) precedes \(w\), and \(w\) is the first occupied vertex of \(G_2\). The restricted orders on both augmented sides are admissible; the order on \(G_2^+\) starts with \(x,w\).

Partition the original stages according to the next vertex born:

1. Births in \(G_1\setminus\{v_1\}\), together with the birth of \(w\): these correspond bijectively to all \(m_1\) stages of \(G_1^+\).
2. Births in \(G_2\setminus\{w\}\): these correspond bijectively to the final \(m_2-1\) stages of \(G_2^+\).

The rate comparison is valid in both groups. Vertices on the relevant side retain their original degrees and neighbours. Once \(w\) is occupied, its pendant contribution in \(G_1^+\) is zero because \(x\) is occupied. Likewise, the pendant contribution of \(x\) in \(G_2^+\) is zero throughout the second group.

Put
\[
M=m_1,\qquad c=m_2-1,\qquad N=M+c.
\]

For (I), the omitted first stage of \(G_2^+\) has rate \(1\). Hence
\[
C(G)\le MH_M+(c+1)H_{c+1}-1
=MH_M+(c+1)H_c.
\]
Define
\[
D(M,c)=(M+c)H_{M+c}-MH_M-(c+1)H_c.
\]
Then
\[
D(1,c)=0,\qquad
D(M+1,c)-D(M,c)=H_{M+c}-H_M>0.
\]
This proves the required bound, strictly when \(M\ge2\).

For (II), a selection of stages has \(a\le M\) stages of the first group and \(b\le c\) of the second. The side assumptions give
\[
\prod_{k\in J}A_k
\ge \frac{a!}{M^a}\frac{b!}{(c+1)^b}.
\]
It remains to verify
\[
\binom{a+b}{b}M^a(c+1)^b\le(M+c)^{a+b}.
\]

The cases \(a=0\) or \(b=0\) are immediate. For positive \(a,b\), minimizing over real \(M>0\) gives
\[
\frac{(M+c)^{a+b}}{M^a}
\ge c^b\frac{(a+b)^{a+b}}{a^ab^b}.
\]
Define
\[
p(a)=\binom{a+b}{b}\frac{a^ab^b}{(a+b)^{a+b}}.
\]
Its ratio satisfies
\[
\frac{p(a+1)}{p(a)}
=\frac{(1+1/a)^a}{(1+1/(a+b))^{a+b}}\le1,
\]
because \((1+1/t)^t\) increases for \(t>0\). Also,
\[
p(1)=\left(\frac b{b+1}\right)^b.
\]
Since \(b\le c\),
\[
(1+1/c)^b p(a)
\le(1+1/b)^b p(1)=1.
\]
This proves the binomial inequality and the bridge reduction for (II).

**PROVED — verification of the class induction and equality.**

The structural assertions in Lemma 3.3 supply exactly the induction needed:

- If every bridge has a leaf endpoint, deleting bridges removes only leaves from a connected remaining core. The piece of that core is the whole graph.
- Cutting a bridge and retaining its opposite endpoint as a pendant leaf preserves the relevant original pieces; the additional leaf piece is a single edge.
- In a graph of diameter at most two, a bridge cannot have two nonleaf endpoints. Otherwise, neighbours on opposite sides of that bridge would be at distance three.

Thus a graph in \(\mathcal D\) either has diameter at most two or splits into two smaller augmented sides in \(\mathcal D\). The induction in P142 is valid.

For completeness, the diameter-two estimate is also correct. If \(S\) dominates its complement, every unoccupied vertex receives at rate at least \(1/N\). Otherwise, choose an unoccupied \(y\) with no neighbour in \(S\). Every \(x\in S\) has an unoccupied neighbour on a two-edge path to \(y\). Writing \(s=|S|\) and \(o=o_S(x)\ge1\),
\[
d(x)\le s-1+o\le so.
\]
Therefore
\[
A(S)\ge1\ge\frac{n-s}{N}.
\]
The distinct positive integers \(n-k\) then give (II).

For equality, the two cases in Section 5 exhaust the class:

- A bridge with two nonleaf endpoints makes the harmonic merging inequality strict for every order.
- A nonstar graph of diameter at most two has two noncut vertices of degree at least two. If there is no cut vertex this is immediate. If \(c\) is a cut vertex, the diameter condition forces \(c\) to be universal. Every other vertex is then noncut, and an edge between two of them exists because the graph is not a star.

For any starting vertex \(v\), choose such a vertex \(y\ne v\). An admissible order occupying \(y\) last exists and has positive probability. Its last rate satisfies
\[
A(V\setminus\{y\})
=\sum_{x\sim y}\frac1{d(x)}
\ge\frac2N>\frac1N.
\]
All other stage bounds remain valid, so this order has strictly smaller conditional mean than \(NH_N\). The unconditional mean is therefore strictly smaller.

For a star, every starting vertex gives the rate multiset
\[
1,\frac{N-1}{N},\ldots,\frac1N.
\]
Its completion time has the comparator distribution and mean \(NH_N\). This completes the verification of Theorem 1.1.

Two scope clarifications would improve the exposition:

- The hypothesis concerns the augmented **pieces** of P19, including pendant representatives of bridges. Requiring only the components remaining after bridge deletion to have diameter at most two is a weaker condition, not covered by this proof.
- The distributional conclusion proved here concerns the continuous-time variable \(\tau\). The relation \(T=n\mathbb E\tau\) transfers expectations; it does not by itself transfer stochastic order to the discrete random number of steps.

**2. Deletion lemma and minimal-counterexample structure**

| Claim | Lines | Verdict |
|---|---:|---|
| Stagewise rate-sum inequality | N6–10 | **CORRECT**, with isolated-vertex contribution defined as zero |
| Stagewise reciprocal inequality | N7–10 | **CORRECT**, with \(1/0=+\infty\) |
| Corollary 5.1 | N11 | **WRONG** |
| Numerical bound in Corollary 5.2 | N12 | **WRONG**; add \(+1\) |
| Admissibility of every deletion under the stated hypothesis | N13 | **CORRECT** |
| Structural conclusion for a smallest counterexample | N14 | **CORRECT after the repair below** |

**PROVED — exact counterexample.**

The assertion at N11 is
\[
\text{“}\sum_{y\in V}C(G-y)\ge N\,C(G)\text{”.}
\]

Take \(G=K_3\), in any order. Its rates are \(1,1\), so \(C(G)=2\). Every deletion leaves an edge with cost \(1\). Thus
\[
\sum_yC(G-y)=3<4=N\,C(G).
\]

The numerical assertion at N12,
\[
C(G)\le\frac{N^2-1}{N}H_{N-1},
\]
also fails on this example: it asserts \(2\le3/2\). Its hypotheses hold: (I) is true on two vertices, and the third vertex has two earlier neighbours.

The mistake is the treatment of the starting vertex. Deleting \(v_1\) removes the original first stage, just as deleting \(v_2\) does. The reciprocal term associated with the empty occupied set after deleting \(v_1\) is not a holding-time term in \(C(G-v_1)\).

**PROVED — corrected deletion lemma.**

For every admissible order,
\[
\boxed{\sum_y C(G-y)\ge N\,C(G)-1,}
\tag{1}
\]
using the note’s infinite-cost convention whenever an included reduced rate vanishes.

First, the stagewise calculation is valid. For a fixed occupied vertex \(x\) of degree \(d\ge2\), summing the change in its contribution over deletions of its neighbours gives
\[
o\frac{-(d-o)}{d(d-1)}
+(d-o)\frac{o}{d(d-1)}=0.
\]
Deleting \(x\) itself removes \(o/d\). For \(d=1\), the additional change is nonpositive when an isolated vertex contributes zero. Hence
\[
\sum_y A_k^{-y}\le N A_k.
\]
Removing the nonnegative term for \(y=v_{k+1}\), then applying Cauchy–Schwarz, yields
\[
\sum_{y\ne v_{k+1}}\frac1{A_k^{-y}}
\ge\frac N{A_k}.
\tag{2}
\]

For each \(k\ge2\), all terms in (2) correspond to actual stages in the restricted deletion orders.

At \(k=1\), however, both deletions \(y=v_1,v_2\) remove this stage. The other \(N-1\) deletions each leave a singleton occupied vertex adjacent to the still-unoccupied \(v_2\), so each reduced rate is \(1\).

Consequently,
\[
\sum_y C(G-y)
\ge (N-1)+N\sum_{k=2}^{N}\frac1{A_k}.
\]
Since \(A_1=1\), this is exactly (1). The constant \(1\) cannot be removed: the triangle attains equality in (1).

**PROVED — repair of Corollary 5.2.**

Suppose every \(v_k\), \(k\ge3\), has at least two earlier neighbours. Then deleting any vertex preserves admissibility of the restricted order, with \(v_2\) becoming the start if \(v_1\) is deleted.

Assuming (I) for graphs on \(n-1\) vertices, (1) gives
\[
N C(G)-1
\le\sum_y C(G-y)
\le(N+1)(N-1)H_{N-1}.
\]
Therefore the corrected bound is
\[
\boxed{
C(G)\le\frac{N^2-1}{N}H_{N-1}+\frac1N.
}
\tag{3}
\]

In particular, adding \(+1\) to the bound printed at N12 is a valid, slightly weaker repair. Formula (3) is the bound obtained directly from the corrected lemma.

Moreover,
\[
NH_N-
\left(\frac{N^2-1}{N}H_{N-1}+\frac1N\right)
=\frac{H_{N-1}+N-1}{N}>0
\]
for \(N\ge2\).

Thus the structural conclusion at N14 survives: a counterexample of smallest vertex count must have some \(v_k\), \(k\ge3\), with exactly one earlier neighbour.

**3. Contraction reduction and the attack on the sufficient inequalities**

**CORRECT — Proposition 6, N17–20.**

The summation range in N18 should explicitly retain the restriction
\[
y\in\{v_2,\ldots,v_n\}.
\]
The contracted parent \(p\) is an earlier neighbour of \(y\), and the quotient is simple.

Let
\[
C_y=\mathbb E_p C(G/(p,y)).
\]
Contracting \(y\) into an earlier neighbour preserves admissibility. For each \(y\), exactly the stage at which \(y\) was born disappears. Consequently,
\[
\sum_{y=v_2}^{v_n}\bigl(C(G)-C_y\bigr)=C(G)+Q,
\]
or equivalently
\[
(N-1)C(G)=\sum_{y=v_2}^{v_n}C_y+Q.
\tag{4}
\]

If \(Q\le N-1\), induction gives
\[
(N-1)C(G)
\le N(N-1)H_{N-1}+N-1.
\]
For \(N\ge2\), division proves
\[
C(G)\le NH_{N-1}+1=NH_N.
\]
The two-vertex base case is immediate. Thus the reduction is valid.

The sufficiency of the deletable-vertex average inequality at N25–27 is also **CORRECT**. There is always at least one deletable vertex, namely the last vertex. An average bound supplies a deletion whose cost difference is at most \(H_{N-1}+1\), and induction finishes the argument.

**PROVED — exact families for both proposed inequalities.**

For a star, every contraction produces a smaller star, and every admissible deletion produces a smaller star. Therefore
\[
Q=N-1,\qquad
\frac1{|D|}\sum_{y\in D}\bigl(C(G)-C(G-y)\bigr)=H_{N-1}+1.
\]

For the path occupied consecutively from an endpoint, with \(N\ge2\),
\[
C(P_{N+1})=2N-1.
\]
Every permitted contraction has cost \(2N-3\), so (4) gives
\[
Q=1\le N-1.
\]
The deletable vertices are exactly the two endpoints. Both deletions have cost \(2N-3\), so the average difference is
\[
2\le H_{N-1}+1.
\]

These verify unbounded families but do not settle either universal inequality.

**NUMERICAL — searches beyond the frozen note.**

The main floating-point attack targeted \(Q\le N-1\). It used independently written quotient construction and direct recomputation of order costs, with random starts and admissibility-preserving edge mutations.

| Vertices | Objective evaluations |
|---:|---:|
| 9 | 4,695 |
| 10 | 4,836 |
| 12 | 5,000 |
| 16 | 5,110 |
| **Total** | **19,641** |

These counts include repeated graphs. No excess \(Q-(N-1)>10^{-8}\) was detected. The reported maximizers were stars; exact rational recomputation gave excess zero.

Separately, exact rational arithmetic checked **20 generated graph-order pairs at each of \(n=9,10,12,16\)**. Both \(Q\le N-1\) and the uniform deletable-vertex average inequality held in all 80 samples.

An initial floating-point deletion search used finiteness of the displayed rates as a substitute for admissibility. Those conditions are different: an impossible order can still have positive displayed rates throughout. That search was invalidated and contributes no evidence here. The source was corrected and its admissibility regression check passed; the corrected floating-point deletion search was not rerun.

**UNRESOLVED.** Neither universal sufficient inequality has been proved or refuted. The searches are limited evidence, not exhaustive checks beyond eight vertices.

**4. Exact verification of the edge-addition example**

**CORRECT — P194:**
\[
T(C_4,v)=12,\qquad
T(C_4+\text{diagonal},v)=\frac{89}{7}
\]
when \(v\) is a diagonal endpoint.

Label the cycle \(0,1,2,3,0\), and add \(02\). Let \(E(S)\) be the expected remaining continuous time. Directly from the transition rates,
\[
E(S)=
\frac{1+\sum_{y\notin S}a_y(S)E(S\cup\{y\})}
{A(S)}.
\]

For the chorded graph,
\[
E(\{0,1,2\})=\frac32,\qquad
E(\{0,1,3\})=\frac34.
\]
At \(S=\{0,1\}\), the arrival rates to \(2,3\) are \(5/6,1/3\), giving
\[
E(\{0,1\})
=\frac{1+(5/6)(3/2)+(1/3)(3/4)}{7/6}
=\frac{15}{7}.
\]
Also,
\[
E(\{0,2\})=\frac34+\frac32=\frac94.
\]
The first recipient from \(0\) is uniform among its three neighbours, so
\[
E(\{0\})
=1+\frac13\left(\frac{15}{7}+\frac94+\frac{15}{7}\right)
=\frac{89}{28}.
\]
Multiplying by \(n=4\) gives \(T=89/7\).

Independent rational dynamic programming returned:

| Graph | Start | \(T\) |
|---|---|---:|
| \(C_4\) | Any vertex | \(12\) |
| \(C_4+02\) | \(0\) or \(2\) | \(89/7\) |
| \(C_4+02\) | \(1\) or \(3\) | \(88/7\) |

Thus edge addition increases the expected completion time from every vertex in this example.

**5. Attribution and literature**

**CORRECT — the constant \(2\) and diameter-two contributions.**

P5, P126, P164 and P242 accurately identify the contributions present in ANS-407:

- The diameter-two pointwise rate bound and its consequences are in ANS-407, lines 186–257.
- The refinement to \(2\ln\ln n\), including the three-exponential convex comparison and integrated tail bound, is in ANS-407, lines 273–336.

The proof printed at P164–182 correctly carries over that refinement. This establishes provenance within these reports; it does not establish external priority.

**CORRECT — Kopfová–Tkadlec’s exact star value.**

P17 correctly attributes the exact harmonic formula to the **proof** of their Theorem 12. The theorem statement gives asymptotic order, but its proof displays
\[
T(K_{1,n-1},v)=n(n-1)H_{n-1}.
\]
Their discussion leaves identification of the slowest undirected graphs open. The paper’s attribution avoids claiming that the exact star expectation is new. [Kopfová–Tkadlec, preprint with supplement](https://arxiv.org/html/2410.09476v1), [published article](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1012868).

**CORRECT, with a logarithm clarification — FPRU.**

P162 correctly credits the classical shortest-path argument. FPRU’s Theorem 2.1 bounds the **synchronous** completion time by
\[
12n\log_2 n
\]
with probability at least \(1-1/n\). Their paper explicitly uses base-two logarithms. Replace the unspecified “\(\log\)” at P233 by “\(\log_2\)”. [FPRU, original paper, pp. 449–450](https://archive.cone.informatik.uni-freiburg.de/lehre/seminar/information_dissemination-s10/paper/fulltext_2.pdf).

The order \(O(n^2\log n)\) for the present discrete convention follows from the same argument: conditional on the current state, a fixed target has expected remaining continuous arrival time at most \(3n\). Blocks of length \(6n\) halve its failure probability. A union bound over targets and tail summation give
\[
\mathbb E\tau\le6n\bigl(\lceil\log_2(n-1)\rceil+2\bigr).
\]
Thus claiming that order as new would be incorrect.

**CORRECT — qualification concerning the synchronous leading constant.**

P162 and P234 appropriately distinguish the synchronous result from the present model. Sauerwald’s Theorem 3.9 gives a \((1+o(1))n\ln n\) synchronous bound with failure probability tending to zero. The constant-factor comparison in Theorem 3.5 does not transfer the sharp leading constant or the \(2\ln\ln n\) remainder. [Sauerwald, thesis, §§3.4–3.5](https://digital.ub.uni-paderborn.de/hsmig/download/pdf/5185).

The cautious novelty language in P237 is appropriate. These checks do not establish priority for the bridge theorem, the tree extremal theorem, the diameter-two theorem, or the logarithmic refinement.

**6. What the Lean statements formalize**

**CORRECT correspondence of statements; compilation and axiom verification were not repeated.**

| Declaration | Source | What its statement covers |
|---|---:|---|
| `TreeColon.rate` | T21–23 | The rational growth rate from the prefix \(\{0,\ldots,k-1\}\) |
| `TreeColon.sum_inv_rate_le` | T129–133 | The order-sum bound for a tree, assuming each nonzero vertex has an earlier neighbour |
| `TreeColon.sum_inv_rate_star` | T213–216 | Equality for the star whose centre is vertex \(0\) |
| `DiamTwo.rate` | D17–19 | The rational growth rate from an arbitrary finite occupied set |
| `DiamTwo.le_rate` | D21–24 | The pointwise diameter-two bound for every nonempty occupied set |

The tree theorem matches N40 and P221 after translating indexing: Lean’s `rate G k`, for \(k=1,\ldots,N\), is the paper’s \(A_k\). Its tree and admissibility assumptions are substantive. The proof establishes positive rate lower bounds before using reciprocal inequalities at T152–173, so the result does not rely on Lean’s totalized inverse at zero.

The star declaration proves centre-start equality. It does not itself formalize leaf-start equality or uniqueness of equality.

The diameter-two declaration uses the correct adjacency-or-common-neighbour hypothesis. It even permits the full occupied set, where both sides are zero. It matches Theorem 4.1.

These files do **not** formalize the bridge decomposition, the stochastic comparison, the connection to \(T\), uniqueness of the star, the deletion or contraction reductions, or Theorem 1.1 as a whole. P228 accurately records this limitation.

The files request axiom reports through `#print axioms`. Reading those commands is not an independent check of their output.

**7. Computation and search record**

All programs and scratch files were written only in the assigned working folder. The main files are:

- `check_exact.py`: rational rates, deletion and contraction costs, admissibility checks, and expected-time dynamic programming.
- `audit_exact.py`: reproducible exact checks.
- `search.cpp`: floating-point discovery search.
- `audit_search.cpp`: admissibility regression and star equality controls.

Fresh verification completed successfully:
```text
python3 audit_exact.py
c++ -O2 -std=c++17 audit_search.cpp -o audit_search
./audit_search
```

Besides the checks described above, `audit_exact.py` verifies:

- The repaired deletion inequality for all 340 admissible labelled graph-order pairs with \(2\le n\le5\). In 214 cases all displayed deletion costs are finite; the remaining cases have an infinite term.
- The bridge binomial inequality in 4,225 integer cases with \(1\le M,c\le10\), \(0\le a\le M\), \(0\le b\le c\).

The frozen programs’ larger enumerations were not independently rerun.

The operating system refused the requested `nice` priority adjustment. The launcher nevertheless executed the two short discovery runs; no heavy computation or Lean run was performed.

Literature searches were performed on **2026-12-24 JST**. They covered the named original sources; web queries for colonization, star extremality, trees, diameter two, and asynchronous push; arXiv- and OEIS-restricted queries; and direct GitHub searches for `colonization` and `"rumor spreading"` in the specified trureturing issue repository and Left to Solve pull requests. The four direct GitHub searches returned no matches. No matching prior theorem was identified in this limited search. This was not an exhaustive code, comment, or literature audit.

The final clock reading was **2026-12-24 10:01:22 JST**.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* `PAPER.md` is a draft of version 1 of [AMR-2026-024](../papers/colonization-times/paper.md), which was not published separately; the changes made after the report are listed in Section 12 of the paper. Sections 7 to 10 of the draft are Sections 9 to 12 of the paper (version 3). `NOTE2.md` is a separate working note that is not included. Its Corollary 5.1, which the report shows to be wrong, is not used or stated in the paper. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `2236c766de9513021daa7c9bed3d040468376a8d4c130d0c49d6437469da891c`.
