# REQ-407: Referee report and results

**Theorems 1–3 and Proposition 4 are CORRECT**, with the clarifications below. The literature discussion needs a substantive correction: the exact star expectation already appears in the proof of Kopfová–Tkadlec’s Theorem 12, and the leading constant \(1+o(1)\) for synchronous push was established by Elsässer–Sauerwald.

**PROVED in this answer:**

- Conjectures I and II hold for **every connected graph of diameter at most two**, for every admissible order. A stronger statement holds for arbitrary initial occupied sets.
- Within that class, the star uniquely maximizes the expected completion time, for every starting vertex.
- Conjecture II holds universally for selections of at most two stages.
- The general-graph estimate can be strengthened to
  \[
  T(G,v)\le n(n-1)\bigl(\ln(n-1)+2\ln\ln(n-1)+O(1)\bigr).
  \]

**COMPUTED:** Independent rational arithmetic verifies Conjectures I and II for all admissible graph-order pairs with \(2\le n\le6\), up to relabeling.

**UNRESOLVED:** Neither conjecture is proved or refuted here for arbitrary connected graphs.

All references to line numbers below concern the frozen `NOTE.md`.

---

**PROVED — Part 1: referee report**

| Claim or step | Lines | Verdict |
|---|---:|---|
| Rates, conditioning on the occupation order, and \(T=n\mathbb E\tau\) | 3–8 | **CORRECT** |
| Star rate sequence and exact expectation | 10 | **CORRECT** |
| Theorem 1: charging births to their parents | 13–16 | **CORRECT** |
| Lemma 0 and its equality condition | 17–18 | **CORRECT** |
| Theorem 1: merging and uniqueness of equality | 19–20 | **CORRECT** |
| Theorem 2, Lemma A | 25–27 | **CORRECT** |
| Theorem 2, Lemma B | 28–29 | **CORRECT** |
| Theorem 2, Lemma C | 30–32 | **CORRECT** |
| Theorem 2: subtree induction | 33–35 | **CORRECT** |
| Theorem 3: first-passage construction and degree bound | 39 | **CORRECT** |
| Theorem 3: exponential-moment estimate and integration | 40–41 | **CORRECT** |
| Proposition 4 | 58–61 | **CORRECT**, taking minimality globally over all counterexamples |
| Assertion that only the star’s \(\Theta(n^2\log n)\) value was proved previously | 70 | **WRONG**: the cited proof displays the exact harmonic-number formula |

The working notes that the reviewer had to read first contain a synopsis of the tree argument, so this was not a blind review. The transition calculations below use independently written code.

**Theorem 1: verification of the complete argument.**

Root the tree at the starting vertex. Write \(c(x)\) for the number of children of \(x\). When the next occupied vertex is a child of \(x\), and \(r\) of \(x\)’s children remain unoccupied,
\[
A_k\ge \frac r{d(x)}.
\]
Every child is occupied once, so summing these charges gives
\[
\sum_{k=1}^{N}\frac1{A_k}
\le c(r)H_{c(r)}
+\sum_{x\ne r,\ c(x)>0}(c(x)+1)H_{c(x)}.
\tag{1}
\]

For completeness, define
\[
D(M,c)=(M+c)H_{M+c}-MH_M-(c+1)H_c.
\]
Then \(D(1,c)=0\), while
\[
D(M+1,c)-D(M,c)=H_{M+c}-H_M>0.
\]
Thus Lemma 0 holds, with equality exactly when \(M=1\).

Merge the nonroot terms of (1) into the root term. Their child counts sum to \(N\), yielding \(NH_N\). Equality permits either no merge, or exactly one merge starting with \(c(r)=1\). These are precisely the star rooted at its center or at a leaf. This also proves strictness for every admissible order on every nonstar tree.

**Theorem 2: verification of the distribution argument.**

The relevant edge variables are independent exponentials with **means** equal to their source degrees. On a rooted tree, the completion times of distinct branches, measured from their common parent’s occupation, are independent.

For Lemma A, put \(a=\sqrt P e^s\), \(b=\sqrt P e^{-s}\), and \(w=t/\sqrt P\). The survival function is
\[
e^{-w\cosh s}
\frac{\sinh(s+w\sinh s)}{\sinh s}.
\]
The logarithmic derivative printed in line 27 is correct:
\[
\frac{\delta\cosh\delta-\sinh\delta}
{\sinh(s+\delta)\sinh s},
\qquad \delta=w\sinh s.
\]
It is nonnegative for \(s>0\); continuity handles \(s=0\).

Consequently, averaging two logarithmic means decreases the exponential sum in stochastic order. Coordinatewise increases of means and convolution preserve that order. Applying the standard finite averaging characterization of weak majorization proves Lemma B, with exactly the direction stated in the note.

For Lemma C, the left side has the exponential-mean multiset
\[
\left\{m,h,\frac h2,\ldots,\frac h{h-1}\right\},
\]
whereas the right side has means
\[
\left\{M,\frac M2,\ldots,\frac Mh\right\},
\qquad M=h+m-1.
\]
A product of \(k\) left-side means is at most either
\[
\frac{h^k}{k!}
\quad\text{or}\quad
\frac{m h^{k-1}}{(k-1)!}.
\]
Both are at most \(M^k/k!\), by the binomial estimate in line 32. Lemma B therefore applies.

Finally, a subtree of size \(h_i\), entered along an edge of mean \(c+1\), is bounded inductively by \(h_i\) independent exponentials of mean \(h_i+c\). Since
\[
h_i\le h-c,
\]
these means are at most \(h\). Taking the independent branch maximum and then applying Lemma C proves the induction. At the original root, the corresponding means are \(h_i+c-1\le N\).

Thus
\[
\tau(G,v)\le_{\mathrm{st}}\max_{1\le i\le N}E_i,
\qquad E_i\overset{\mathrm{iid}}{\sim}\operatorname{Exp}(\text{mean }N).
\]
The moment and quantile consequences follow.

**Theorem 3: verification and an explicit finite bound.**

Assign independent directed-edge passage times
\[
X_{(x,y)}\sim\operatorname{Exp}(\text{mean }d(x)).
\]
This realizes the asynchronous push process. For a fixed ordinary shortest path to \(y\), its passage sum \(S_y\) bounds the actual occupation time of \(y\).

Any graph vertex has at most three neighbors on a shortest path. Hence the sum of source degrees along the path is at most \(3n\). For
\[
\theta=\frac{1-\varepsilon}{N},
\]
convexity gives
\[
\log\mathbb E e^{\theta S_y}
\le \frac{3n}{N}\ln(1/\varepsilon).
\]
The union bound and tail integration consequently give
\[
\mathbb E\tau
\le
\frac{N}{1-\varepsilon}
\left(
\ln N+\frac{3n}{N}\ln(1/\varepsilon)+1
\right).
\tag{2}
\]
Taking \(\varepsilon=1/\ln n\) for sufficiently large \(n\) proves the claimed uniform asymptotic bound. The finitely many smaller values can be absorbed into the constant.

A stronger estimate is proved below.

**Proposition 4: verification of the change of graph.**

Minimality must mean the smallest \(j\) **among counterexamples on all graphs and all admissible orders**. Under that interpretation, the proof works.

If \(A_k\ge j/N\), deleting this factor leaves a counterexample with \(j-1\) stages. Hence \(A_k<j/N\).

Suppose the unoccupied boundary consists of one vertex \(w\). Let \(E\) be its number of neighbors in \(S\). Then \(A_k\ge E/s\), and \(G[U]\) is connected. Construct \(G'\) from \(G[U]\) by adding \(E\) leaves at \(w\).

The point requiring explanation in line 60 is that its initial occupied set can be embedded in a singleton-start admissible order:
\[
\ell_1,\ w,\ \ell_2,\ldots,\ell_E.
\]
After this prefix, follow the original order after \(w\). All relevant degrees and all later rates agree with the original process. Thus global minimality applies to the selected \(j-1\) later stages.

Set
\[
a=u+E-1,\qquad \delta=s-E,\qquad N=a+\delta.
\]
Since \(j\le u\),
\[
N^j\ge a^{j-1}(a+j\delta),
\]
and
\[
E(a+j\delta)-js
\ge (E-1)(E+j\delta)\ge0.
\]
Therefore
\[
\prod_{i\in J}A_i
\ge \frac Es\frac{(j-1)!}{a^{j-1}}
\ge \frac{j!}{N^j},
\]
a contradiction. No substantive gap remains.

---

**PROVED — Part 2: both conjectures for all graphs of diameter at most two**

The following pointwise lemma is stronger than either requested inequality on this class.

**Lemma.** Let \(G\) have diameter at most two. For every nonempty proper subset \(S\subset V(G)\),
\[
\boxed{A(S)\ge\frac{n-|S|}{n-1}.}
\tag{3}
\]

**Proof.** Write \(s=|S|\), \(u=n-s\).

If \(S\) dominates its complement, each unoccupied vertex has an occupied neighbor of degree at most \(N\). Therefore
\[
A(S)=\sum_{y\notin S}a_y(S)\ge\frac uN.
\]

Otherwise, choose an unoccupied vertex \(y\) with no neighbor in \(S\). For each \(x\in S\), a path of length at most two from \(x\) to \(y\) must pass through an unoccupied neighbor of \(x\). Thus every \(x\in S\) has \(o_S(x)\ge1\). Moreover,
\[
d(x)\le s-1+o_S(x)\le s\,o_S(x).
\]
Consequently
\[
A(S)\ge\sum_{x\in S}\frac1s=1\ge\frac uN.
\]
This proves (3). \(\square\)

For any occupation order, (3) gives
\[
A_k\ge\frac{n-k}{N}.
\]
It follows immediately that
\[
\sum_{k=1}^{N}\frac1{A_k}\le NH_N.
\]
For any \(j\) selected stages, their values of \(n-k\) are distinct positive integers, so
\[
\prod_{k\in J}A_k
\ge\frac{\prod_{k\in J}(n-k)}{N^j}
\ge\frac{j!}{N^j}.
\]
These are Conjectures I and II.

The lemma applies even when \(S\) is disconnected. Starting from any nonempty occupied set \(S_0\), with \(u_0=n-|S_0|\), it gives
\[
\sum_{\text{remaining stages}}\frac1{A_k}\le NH_{u_0},
\qquad
\tau(S_0)\le_{\mathrm{st}}
\max_{1\le i\le u_0}E_i,
\]
where the \(E_i\) are independent exponentials of mean \(N\). The stochastic bound follows by coupling each conditional holding time with an exponential of rate \(u/N\).

This class includes all complete multipartite graphs, all graphs with a universal vertex, and all graphs with minimum degree at least \(\lfloor n/2\rfloor\). It permits arbitrarily large cyclomatic number.

**Uniqueness of the expected-time maximizer within this class.**

A nonstar graph of diameter at most two has at least two vertices of degree at least two whose deletion leaves the graph connected:

- If there is no cut vertex, every vertex qualifies.
- If \(c\) is a cut vertex, the diameter condition forces \(c\) to be universal. Every other vertex can then be deleted without disconnecting the graph. Since the graph is not a star, an edge between two such vertices supplies the required pair.

For any starting vertex \(r\), choose one such vertex \(y\ne r\). There is a positive-probability admissible order that occupies \(G-y\) first and \(y\) last. Its final rate satisfies
\[
A(V\setminus\{y\})
=\sum_{x\sim y}\frac1{d(x)}
\ge\frac{d(y)}N>\frac1N.
\]
All stage bounds hold, and this order has a strict one. Hence
\[
T(G,r)<nNH_N
\]
for every nonstar graph in the class. Stars attain equality from every starting vertex.

**A universal consequence: Conjecture II for \(j\le2\).**

For every connected graph, \(A(S)\ge1/N\), proving the one-stage case.

If a two-stage counterexample existed, Proposition 4 would apply with globally minimal \(j=2\). Its first selected stage would have at least two unoccupied boundary vertices. Each contributes at least \(1/N\) to \(A_k\), contradicting \(A_k<2/N\).

More generally, a globally minimal counterexample must have
\[
j\ge3,\qquad 2\le q\le j-1,
\]
where \(q\) is the number of unoccupied boundary vertices at its first selected stage.

---

**PROVED — strengthening Theorem 3 to \(2\ln\ln n\)**

Fix a shortest path
\[
x_0=r,x_1,\ldots,x_L=y.
\]
Its source-degree sum satisfies the slightly sharper estimate
\[
\sum_{i=0}^{L-1}d(x_i)
\le 3(n-L-1)+2(L-1)+1
=3n-L-4
\le3N.
\tag{4}
\]
Here vertices outside the path contribute at most three incidences each, edges between source vertices contribute \(2(L-1)\), and the target contributes one incidence.

We need an elementary comparison for independent unit-mean exponentials \(Z_i\):

> If \(0\le a_i\le N\) and \(\sum_i a_i\le3N\), then for every increasing convex function \(\phi\),
> \[
> \mathbb E\phi\!\left(\sum_i a_iZ_i\right)
> \le \mathbb E\phi(NZ_1+NZ_2+NZ_3).
> \tag{5}
> \]

To prove it, fix two coefficients with constant sum. Their expected convex test function is convex in their difference and symmetric under exchanging them. Concentrating the pair until one coefficient is \(0\) or \(N\) therefore increases the expectation. Repetition leaves at most three nonzero coefficients; increasing those coefficients to \(N\) proves (5).

Let \(Z\) have the gamma distribution with shape three and scale \(N\). Equations (4)–(5), applied to \(\phi(z)=(z-a)_+\), give
\[
\mathbb E(S_y-a)_+\le\mathbb E(Z-a)_+.
\]
For \(t\ge N\), take \(a=t-N\). Then
\[
\Pr(S_y>t)
\le\frac{\mathbb E(Z-(t-N))_+}{N}
=e^{1-t/N}
\left(\frac{t^2}{2N^2}+\frac tN+\frac32\right).
\]
Therefore
\[
\Pr(\tau>t)
\le
N e^{1-t/N}
\left(\frac{t^2}{2N^2}+\frac tN+\frac32\right).
\tag{6}
\]

Writing \(x_0=t_0/N\ge1\) and integrating (6) yields
\[
\frac{\mathbb E\tau}{N}
\le
x_0+
N e^{1-x_0}
\left(\frac{x_0^2}{2}+2x_0+\frac72\right).
\tag{7}
\]
Choose \(x_0=\ln N+2\ln\ln N+C\), for sufficiently large \(N\). The second term is bounded uniformly. Thus
\[
\boxed{
T(G,r)\le nN\bigl(\ln N+2\ln\ln N+O(1)\bigr).
}
\tag{8}
\]
All constants are independent of \(G\) and \(r\). This establishes an improvement relative to the frozen note; external priority for this refinement is not established by the search below.

---

**Literature comparison and novelty assessment**

**Kopfová–Tkadlec (2025).** Their undirected-graph theorem gives
\[
T(G)\le4n^{5/2}+o(n^{5/2}),
\]
and the published discussion leaves identification of the slowest undirected graph open. Theorem 3 of the frozen note improves that displayed bound. However, although their star theorem is stated asymptotically, its proof already displays
\[
T(K_{1,N},v)=nNH_N.
\]
Thus the exact star expectation is not new. [Published article](https://journals.plos.org/ploscompbiol/article?id=10.1371/journal.pcbi.1012868), [preprint, Theorems 3 and 12](https://arxiv.org/html/2410.09476v1).

**Feige–Peleg–Raghavan–Upfal (1990).** Their Theorem 2.1 gives a synchronous push completion bound of \(12n\log_2 n\) with probability at least \(1-1/n\). The base-two convention and the probability qualification matter. Their proof already uses the shortest-path degree-sum bound \(3n\). [Original paper, pp. 449–450](https://archive.cone.informatik.uni-freiburg.de/lehre/seminar/information_dissemination-s10/paper/fulltext_2.pdf).

Applying that same Markov-block argument directly to continuous clocks gives
\[
\mathbb E\tau\le6n\bigl(\lceil\log_2 N\rceil+2\bigr).
\]
Indeed, each target has conditional expected remaining passage time at most \(3n\); blocks of length \(6n\) halve its failure probability. A union bound and integration give the formula. Thus the order \(O(n^2\log n)\) in the requested discrete convention is already accessible from the classical argument.

**Elsässer–Sauerwald: an essential missing reference.** Their *On the runtime and robustness of randomized broadcasting* appeared at ISAAC 2006 and in *Theoretical Computer Science* 410 (2009), 3414–3427. It establishes the asymptotically sharp synchronous bound \((1+o(1))n\ln n\). Sauerwald’s thesis, §3.5, Theorem 3.9, supplies an accessible proof; §3.4, Theorem 3.5, compares normalized sequential and parallel push within constant factors. These comparisons do not by themselves transfer the precise leading constant or remainder between the models. [Article record](https://doi.org/10.1016/j.tcs.2008.04.017), [thesis](https://digital.ub.uni-paderborn.de/hsmig/download/pdf/5185).

**Push versus push&pull.** The process here is exactly asynchronous **push** under unit-rate vertex clocks. Acan–Collevecchio–Mehrabian–Wormald study push&pull, obtaining linear expected spread-time bounds even for pull alone. Those upper bounds cannot be applied to the slower push-only process. The original discrete convention costs an additional factor \(n\) in expectation. [Their paper](https://arxiv.org/abs/1411.0948).

The defensible novelty assessment is therefore:

- The exact star expectation and the general \(O(n^2\log n)\) order are **not new**.
- Leading constant \(1\) was already known for synchronous push.
- The frozen note supplies a valid short proof with an explicit remainder for its exact asynchronous model.
- I found no matching prior statement of the tree extremal theorem or its stochastic strengthening in the sources inspected.
- Priority for those tree results, the diameter-two theorem above, and refinement (8) remains **unverified**. No first-discovery claim is justified by this search.

---

**COMPUTED — independent exact verification**

The program `check_exact.py` was written in the designated working folder using Python’s rational arithmetic. It derives transitions directly from the definition.

For the expected remaining continuous time \(E(S)\) and maximum remaining order sum \(M(S)\), it uses
\[
E(S)=
\frac{1+\sum_{y\notin S}a_y(S)E(S\cup\{y\})}{A(S)},
\]
\[
M(S)=\frac1{A(S)}
+\max_{y:\,a_y(S)>0}M(S\cup\{y\}),
\]
with both values zero at \(S=V\).

The following values were recomputed. The expectation column is in the original discrete time units.

| Graph | Starting vertex | \(T(G,v)\) | \(M(G,v)\) |
|---|---|---:|---:|
| \(K_{1,4}\) | Any | \(125/3\) | \(25/3\) |
| \(P_4\) | Endpoint | \(20\) | \(5\) |
| \(P_4\) | Internal | \(18\) | \(5\) |
| \(P_5\) | Endpoint | \(35\) | \(7\) |
| \(P_5\) | Next to endpoint | \(125/4\) | \(7\) |
| \(P_5\) | Center | \(55/2\) | \(6\) |
| \(C_5\) | Any | \(20\) | \(4\) |
| \(K_5\) | Any | \(50/3\) | \(10/3\) |
| \(K_{2,3}\) | Any | \(1675/84\) | \(115/28\) |
| Triangle with one pendant leaf | Attachment vertex | \(578/35\) | \(34/7\) |
| Same | Other triangle vertex | \(654/35\) | \(5\) |
| Same | Pendant leaf | \(74/5\) | \(37/10\) |

For exhaustive order checks, label vertices by their occupation order. Each vertex \(i>0\) chooses a nonempty subset of its predecessors as neighbors. This enumerates every admissible graph-order pair up to relabeling.

| \(n\) | Increasing labeled graphs examined | Violations of I | Violations of II |
|---:|---:|---:|---:|
| 2 | 1 | 0 | 0 |
| 3 | 3 | 0 | 0 |
| 4 | 21 | 0 | 0 |
| 5 | 315 | 0 | 0 |
| 6 | 9,765 | 0 | 0 |
| **Total** | **10,105** | **0** | **0** |

For II, checking the products of the \(j\) smallest rates checks all selections of \(j\) stages. Equality in I occurred only for stars. The diameter-two rate bound was also checked at every enumerated prefix satisfying that diameter condition.

Reproduction commands:
```text
python3 check_exact.py
python3 check_exact.py 6
```

A stronger pointwise statement does fail outside the proved class: on \(P_4\), occupation from an endpoint gives rates
\[
1,\frac12,\frac12.
\]
At the second stage, \(A_2=1/2<2/3=(n-2)/N\). Both conjectured aggregate inequalities still hold.

---

**CONJECTURED / UNRESOLVED**

Conjectures I and II remain unproved here for general connected graphs. No counterexample was found.

The results above restrict any globally minimal counterexample to II to \(j\ge3\) and diameter at least three. At its first selected stage,
\[
A_k<\frac jN\le\frac{|U|}{N}.
\]
Thus \(S\) cannot dominate \(U\). Also \(A_k<1\), so some occupied vertex has no unoccupied neighbor: otherwise the elementary \(A(S)\ge1\) argument used above applies. Such an occupied interior vertex and an undominated unoccupied vertex have distance at least three.

**Search and access record.** Work and literature searches were performed on **2026-12-24 JST**; the final clock reading was **09:33:43 JST**. Searches covered the named papers, asynchronous push, star extremality, tree stochastic domination, and logarithmic remainder bounds. Direct GitHub connector searches for `colonization` and `"rumor spreading"` returned no matches in Left to Solve pull requests or the specified trureturing issue repository. Site-restricted OEIS and repository web searches supplied no relevant match. These searches are not exhaustive code or comment audits.

The published supplementary PDF, the full Elsässer–Sauerwald journal text, and the direct OEIS search page were not retrieved. The comparison therefore uses the accessible published article, preprint, original FPRU paper, and Sauerwald thesis. The sandbox refused the requested `nice` priority adjustment; no bypass was attempted. Computations remained small, with one job at a time; no Lean or heavy search was run.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about an earlier note (`NOTE.md`, not included), written before the text of [AMR-2026-024](../papers/colonization-times/paper.md). Conjectures I and II of the report are the statements (I) and (II) of the paper. Section 12 of the paper lists what was taken over from the report. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `fe3b27af91f43eca02768fa031ea35358ce622e0835bd81dc4a212c416deaecf`.
