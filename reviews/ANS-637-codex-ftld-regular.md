# Referee report on a working note for AMR-2026-072

**Mathematical verdict: PROVED.** The three lower bounds, the stated exceptions, and the constructions for every admissible \(n\ge 6(d+2)^2\) are correct. The exchange argument has the required counting margin. The DET special pair works.

The literature question remains partly **GAP**: I could not read Slater (2002) or the complete texts of the two cited cubic-graph papers. The note also needs an attribution correction.

All line references below refer to the frozen `NOTE.md`.

| Requested item | Verdict | References |
|---|---|---|
| DET lower bound, including odd \(s\Rightarrow s-r\ge3\) | **PROVED** | Lines 34–44 |
| Counting and termination in Lemma 1 | **PROVED** | Lines 73–87 |
| DET special pair | **PROVED** | Lines 62, 69, 91–94 |
| Necessity and sufficiency of the exceptions | **PROVED**, in the stated large-\(n\) range for sufficiency | Lines 13–17, 30–44, 48–112 |
| Constructions for every admissible \(n\) in range | **PROVED** | Lines 48–112 |
| Literature coverage and historical attribution | **GAP**, with a specific correction below | Lines 123–127 |

## 1. Lower bounds and the odd DET obstruction

Write \(H=G[S]\) and
\[
X=\sum_{v\in V(G)}|N[v]\cap S|.
\]
Double counting gives
\[
X=\sum_{u\in S}(\deg_G(u)+1)\le(d+1)s.
\]

For ERR, \(X\ge3n\), proving
\[
s\ge\left\lceil\frac{3n}{d+1}\right\rceil.
\]

For RED, \(X\ge2n\), proving
\[
s\ge\left\lceil\frac{2n}{d+1}\right\rceil.
\]
If \(2n=(d+1)s\), every vertex is exactly twice dominated. In particular, every detector has exactly one neighbor in \(H\), so \(H\) is a perfect matching and \(s\) is even. This proves the RED exception.

For DET, let \(p\) count non-detectors with two-element traces, and let \(r\) count leaves of \(H\). Then
\[
3n-p-r\le X\le(d+1)s.
\]

Every vertex of \(H\) has positive degree. Distinct leaves have distinct neighbors, since otherwise their detector traces would coincide. Thus the set \(W\) of leaf neighbors has cardinality \(r\).

A two-element non-detector trace cannot contain a vertex of \(W\): if
\[
B_v=\{a,b\},\qquad B_u=\{a\}
\]
for a leaf \(u\), then both alternatives in the mixed DET condition fail. Two two-element non-detector traces must also be disjoint, since otherwise each directed difference has size at most one. Consequently
\[
2p\le s-r.
\]
It follows that
\[
(d+2)s-3n
 \ge s-p-r
 \ge\left\lceil\frac{s-r}{2}\right\rceil
 \ge0.
\]
This proves the general DET lower bound.

The parity refinement in lines 39–42 is correct. Put \(t=s-r\), the number of non-leaves of \(H\).

- If \(t=0\), every component is \(K_2\), so \(s\) is even.
- If \(t=1\), the unique non-leaf has at least two leaf neighbors. Those leaves have equal neighborhoods, a contradiction.
- If \(t=2\), each non-leaf has at most one leaf neighbor. To have degree at least two, the two non-leaves must be adjacent and each must have exactly one leaf neighbor. Their component is \(P_4\); all other components are \(K_2\). Again \(s\) is even.

Hence odd \(s\) implies \(t\ge3\), and therefore
\[
\boxed{s\text{ odd}\ \Longrightarrow\ (d+2)s-3n\ge2.}
\]

Thus odd \(s_0\) with \(\delta_0\in\{0,1\}\) is impossible. This argument applies to maximum degree at most \(d\), without regularity or connectedness.

## 2. Lemma 1: the exchange count

**PROVED.** In particular, there is no missing factor in either exclusion count.

Let
\[
I=\sum_u g(u),\qquad L=1+kg+f.
\]
For each point, at most \(kg\) points co-occur with it in traces, at most \(f\) form forbidden pairs with it, and one is the point itself. Thus its relation neighborhood has size at most \(L\).

The initial cyclic distribution is valid when the occurrences of each point are consecutive: its block has length at most \(g\le N\), so it visits distinct traces. Every trace receives either the floor or the ceiling of the average size.

Fix a defective pair \(\{x,y\}\subseteq A\). Count potential exchanges by **incidences** \((z,A')\), of which there are exactly \(I\).

The first bad class consists of incidences for which \(z\) is related to some member of \(A\setminus\{x\}\). There are at most \(kL\) possible points \(z\), each occurring at most \(g\) times, giving
\[
kLg.
\]

For the second class, choose a point \(c\) related to \(x\), then a trace \(A'\) containing \(c\), then a point \(z\in A'\setminus\{c\}\). This gives at most
\[
L\cdot g\cdot k.
\]
It counts every incidence for which \(A'\setminus\{z\}\) contains a point related to \(x\).

Thus \(I>2kLg\) guarantees a permissible exchange.

The exclusions also guarantee
\[
A'\ne A,\qquad z\notin A,\qquad x\notin A'.
\]
Indeed, \(z=x\) is excluded because \(x\) is related to \(y\), and every other point of \(A\) is related to itself.

Every newly introduced pair is non-forbidden and had multiplicity zero before the exchange. The new pairs are mutually distinct: equality between \(\{z,a\}\) and \(\{x,c\}\) would require either \(z=x\), or \(a=x\), both excluded.

Removing old pair occurrences cannot increase \(\Phi\). Removing \(\{x,y\}\) decreases it by at least one, while adding the new pairs contributes zero. Therefore \(\Phi\) strictly decreases. Since it is a nonnegative integer, the process terminates.

The numerical sufficient conditions in lines 82–86 are also correct:

| Case | Sufficient comparison |
|---|---|
| RED | \(I\ge s(d-1)-1>4(2d+1)(d-1)\) if \(s\ge8d+5\) |
| DET, \(d\ge4\) | \(I\ge s(d-1)-5>6(3d+2)(d-1)\) if \(s\ge18d+14\) |
| ERR, \(d\ge4\) | \(I=s(d-2)>6(3d-1)(d-2)\) if \(s>18d-6\) |
| DET, \(d=3\) | \(I\ge2s-6>72\) if \(s\ge40\) |
| ERR, \(d=3\) | \(I\ge s-2>40\) if \(s\ge43\) |

All follow from the detector-count bounds in line 48.

## 3. The DET special pair and separation conditions

**PROVED.** Label the exceptional path
\[
a-c-m-e-b
\]
and take the special trace \(P=\{a,b\}\).

Its interaction with every detector on the path is explicit:

| Detector \(u\) | \(B_u\) | An element of \(B_u\setminus P\) |
|---|---|---|
| \(a\) | \(\{c\}\) | \(c\) |
| \(c\) | \(\{a,m\}\) | \(m\) |
| \(m\) | \(\{c,e\}\) | \(c\) |
| \(e\) | \(\{m,b\}\) | \(m\) |
| \(b\) | \(\{e\}\) | \(e\) |

Every detector outside this path has a nonempty neighborhood disjoint from \(P\). Thus \(B_u\nsubseteq P\) for every detector \(u\), satisfying the second alternative of the mixed DET condition.

An ordinary trace cannot contain both endpoints, because \(P\) is forbidden. Hence it meets \(P\) in at most one point. Since its size is at least three,
\[
|A\setminus P|\ge2.
\]
This proves separation between the special non-detector and every ordinary non-detector.

The remaining arguments in lines 90–96 are correct:

- Ordinary traces intersect in at most one point, giving the required non-detector separation.
- Distinct members of \(B_u\) are at distance two in \(H\); hence an ordinary trace meets \(B_u\) in at most one point.
- For RED, failure of mixed separation would put a trace of size at least two inside \(N_H[u]\), contradicting the prohibition on pairs at distance at most two.
- For ERR, mixed symmetric difference has size at least \(3+2-2=3\), and deleting \(u\) leaves at least two elements.
- DET detector neighborhoods are distinct in each of \(P_2,P_4,P_5\), and nonempty neighborhoods in distinct components cannot coincide.
- For ERR, minimum degree two and absence of triangles and quadrilaterals rule out detector pairs with symmetric difference contained in the pair itself.

One wording improvement is needed at line 58: replace “two far vertices” by an explicit chord choice. For example, label \(C_s\) cyclically and add
\[
\{0,\lfloor s/2\rfloor\}.
\]
Both cycle arcs between its endpoints have length at least four in the stated range, so the resulting graph has no cycle of length three or four. This supplies the precise property used at line 96.

## 4. Construction for every admissible \(n\)

**PROVED.** The argument is uniform in \(n\); it does not extrapolate from the computational sweep.

Let \(s=F(d,n)\), let \(\varepsilon\) indicate whether a special pair is present, and put
\[
N=n-s-\varepsilon.
\]
The definition of \(F\) gives
\[
0\le\delta\le q+1,\qquad s\le\frac{pn}{q}+2.
\]
For all three parameter choices, \(p/q\le3/4\). Therefore
\[
N\ge\frac n4-3
 \ge\frac32(d+2)^2-3
 \ge d+9.
\]
This directly supplies both the required number of traces and \(g\le N\), without circular dependence on the exchange lemma.

Let \(t=I-bN\). The incidence calculations are:

| Case | \(I=\sum g(u)\) | \(t\) |
|---|---:|---:|
| RED, even \(s\) | \((d-1)s\) | \(\delta\) |
| RED, odd \(s\) | \((d-1)s-1\) | \(\delta-1\) |
| DET, \(d\ge4\), even \(s\) | \((d-1)s\) | \(\delta\) |
| DET, \(d\ge4\), odd \(s\), special pair removed | \((d-1)s-5\) | \(\delta-2\) |
| ERR, \(d\ge4\) | \((d-2)s\) | \(\delta\) |
| DET or ERR, \(d=3\) | \(3N\) | \(0\) |

Odd target sizes have \(\delta\ge1\) for RED and \(\delta\ge2\) for DET. Thus
\[
0\le t\le q+1\le d+3<N.
\]
Exactly \(t\) ordinary traces can have size \(b+1\), with the others of size \(b\).

For cubic DET, parity gives even \(\delta\in\{0,2,4,6\}\) when \(s\) is even. Replacing \(\delta/2\) matching components by \(P_4\) adds exactly \(\delta\) to the internal degree sum, making \(I=3N\). When \(s\) is odd, necessarily \(\delta=3\), and \(P_5+M\) gives \(I=3N\).

For cubic ERR, \(\delta\in\{0,2\}\). The chord in the latter case removes exactly two available cross incidences, again making \(I=3N\).

The forbidden-pair bounds used in Lemma 1 are valid: at most two per point for RED, four for DET, four for an unchorded ERR cycle, and seven for the chorded cubic ERR graph. The lower bounds on \(s\) in line 48 ensure the strict exchange inequalities proved above.

### Completing the residual degrees

If \(C\) is the total number of cross edges and \(e(H)\) is the number of internal detector edges, then
\[
C=ds-2e(H).
\]
The sum of required degrees on the non-detectors is
\[
d(n-s)-C=dn-2ds+2e(H),
\]
which is even because \(dn\) is even.

The zero-one cases in line 100 are therefore realizable by a matching. All other positive residual degrees lie in precisely the intervals displayed in lines 105–108.

For completeness, the graphicality criterion used there has the following short proof. Suppose \(m\) positive integer degrees lie in \([\beta,\alpha]\), have even sum, and
\[
m\beta\ge\frac{(\alpha+\beta+1)^2}{4}.
\]
This also implies \(m\ge\alpha+1\). For an Erdős–Gallai index \(k\le\beta\), its right-hand side is \(k(m-1)\ge k\alpha\). For \(k>\beta\), it is at least
\[
k(k-1)+(m-k)\beta.
\]
Subtracting the upper bound \(k\alpha\) for the left-hand side gives
\[
k^2-(\alpha+\beta+1)k+m\beta\ge0.
\]
Thus every Erdős–Gallai inequality holds.

The thresholds in the note’s table are correct and at most \(d+2\). There are at least \(N\) positive entries in the cases with positive lower endpoint. For DET with \(d=4\), only ordinary size-four traces have zero residual degree; their number is at most seven. Hence there are at least
\[
N-7\ge6
\]
positive entries, exceeding the required threshold four.

The resulting residual graph is simple and lies wholly outside \(S\). It changes none of the traces or separation conditions already verified. This completes the construction for every \(n\ge6(d+2)^2\) with \(dn\) even.

## 5. The exception lists are exact

**PROVED.**

Necessity follows from Section 1:

- RED excludes \(s=s_0\) exactly in the listed equality-and-oddness case.
- DET excludes \(s=s_0\) whenever \(s_0\) is odd and \(\delta_0\le1\).
- ERR has the stated counting lower bound.

Sufficiency follows from the construction:

- Every nonexceptional case realizes \(s_0\).
- Every exceptional RED or DET case realizes \(s_0+1\).
- Every ERR case realizes \(s_0\).

Consequently, throughout the stated range,
\[
\boxed{
\begin{aligned}
\min_G\operatorname{RED:LD}(G)
 &=\left\lceil\frac{2n}{d+1}\right\rceil
   +\mathbf1_{\{s_0\text{ odd},\,\delta_0=0\}},\\
\min_G\operatorname{DET:LD}(G)
 &=\left\lceil\frac{3n}{d+2}\right\rceil
   +\mathbf1_{\{s_0\text{ odd},\,\delta_0\in\{0,1\}\}},\\
\min_G\operatorname{ERR:LD}(G)
 &=\left\lceil\frac{3n}{d+1}\right\rceil,
\end{aligned}}
\]
where each minimum is over simple \(d\)-regular graphs of order \(n\), without a connectedness requirement.

The cubic residue formulas in lines 20–22 follow correctly.

## 6. Numerical verification

These are **NUMERICAL** results, separate from the proofs above.

I copied the frozen bundle into the assigned working folder and ran its complete `run_checks.sh`. It exited successfully with `ALL CHECKS PASSED`:

- All 14 prescribed small regular-graph enumerations completed; none of the 42 reported parameter values violated the lower bound.
- All 183 saved graph/set examples passed.
- All 168 construction cases beginning at \(6(d+2)^2\), for \(3\le d\le7\), passed.
- All 138 construction cases beginning at \(2(d+2)^2\), for \(3\le d\le6\), passed.
- All prescribed single-detector-deletion controls failed the defining conditions, as expected.

Those results reproduce the supplied implementations; they are not independent implementations.

I also wrote `independent_checks.py`, independently of the frozen code, and obtained:

| Check | Range and result |
|---|---|
| Odd DET leaf obstruction | All 33,867 labelled simple graphs on \(1\)–\(6\) vertices; among 19,266 with nonempty, pairwise distinct open neighborhoods, all 449 odd-order cases satisfied \(s-r\ge3\) |
| Construction arithmetic | 205,173 admissible type/\(d\)/\(n\) cases, \(3\le d\le300\), with \(6(d+2)^2\le n<6(d+2)^2+2q\); all asserted inequalities passed |
| Exchange sanity checks | 600 generated set systems; 13,105 candidate incidences examined; all 253 permissible exchanges strictly decreased \(\Phi\) |
| Special pair | All five \(P_5\) detector neighborhoods satisfied the required mixed condition |

The independent log is `independent_checks.log`; the reproduced suite log is `frozen_checks.log`.

The environment rejected the requested `nice` priority adjustment with `Operation not permitted`. The invoked commands nevertheless continued and completed successfully. I did not attempt to bypass the priority restriction.

No finite sweep establishes the all-\(n\) theorem; that conclusion rests on Sections 1–5.

## 7. Literature findings and remaining gaps

The literature search was performed on **2026-12-25 JST**. It used exact-title, author, maximum-degree, regular-graph, and formula searches, followed by examination of accessible primary-paper text. No novelty claim is justified by this bounded search.

### Characterizations: verified

The definitions in lines 9–11 agree with Jean–Seo’s published characterizations. A particularly useful accessible source is their king-grid preprint, whose Theorems 1.2–1.4 reproduce all three characterizations together. [Jean–Seo, arXiv:2201.09399v2](https://arxiv.org/pdf/2201.09399v2)

### Historical attribution: correction required

Line 127 describes Slater (2002) as the original paper for all three concepts. That wording should be replaced.

Jean–Seo explicitly explain that Slater’s “FTLD” corresponds to their **DET:LD**, and credit their own work with introducing RED:LD and ERR:LD. They also distinguish their LD characterizations from earlier general distinguishing-system results. Thus line 123’s attribution of “the RED idea” to Slater needs qualification if it means the modern detector-removal parameter. [Jean–Seo, §2](https://arxiv.org/pdf/2201.09399v2)

A supported replacement is:

> Slater introduced FTLD, corresponding to the present DET:LD terminology. Jean and Seo subsequently studied RED:LD and ERR:LD and established characterizations of the three variants.

This correction does not affect any proof here.

### What I verified in accessible full text

**RED.** I examined the relevant portions of *On Redundant Locating-Dominating Sets*. The paper gives the general characterization and uses the same elementary domination/share argument for cycles, the square grid, and infinite complete \(k\)-ary trees. Theorem 16 gives density \(2/(k+2)\) for the latter. I did not locate the finite maximum-degree theorem or the exact regular-order minimum with the parity exception in the examined text. [Jean–Seo, arXiv:2209.04500](https://arxiv.org/pdf/2209.04500)

**ERR.** Theorem 4.1 of the error-correction preprint explicitly gives the cubic lower density \(3/4\), using three-fold domination. The paper also gives the corresponding elementary domination bounds for several regular grids. Its Theorem 2.4 and Corollary 2.2 support the note’s ERR definition. I did not locate the general finite maximum-degree statement or the all-order regular minimum in the examined text. [Jean–Seo, arXiv:2212.08193](https://arxiv.org/pdf/2212.08193)

The RED and ERR maximum-degree inequalities are immediate consequences of these established domination requirements. They should be presented as elementary counting bounds, without a novelty claim.

### What I verified only from abstracts or metadata

**DET cubic bound.** The accessible abstract of *Progress on fault-tolerant locating-dominating sets* states the cubic lower density \(3/5\) and an infinite family attaining it. The journal citation is *Discrete Mathematics, Algorithms and Applications* **15**(2), 2250080 (2023), DOI 10.1142/S179383092250080X. I could not examine its full proof or exclude additional general-degree results in its body. [Accessible abstract](https://eurekamag.com/research/096/343/096343321.php), [publication metadata](https://portal.mardi4nfdi.de/wiki/Progress_on_fault-tolerant_locating-dominating_sets)

**Cubic RED/ERR paper.** The accessible abstract of *Extremal cubic graphs for fault-tolerant locating domination*, *Theoretical Computer Science* **917** (2022), 94–106, confirms extremal cubic results for RED:LD and ERR:LD. Its complete text was not accessible, so I did not independently verify its precise bounds or its coverage of individual orders. [Publisher abstract](https://www.sciencedirect.com/science/article/pii/S0304397522001591)

### Sources I could not read, or did not examine

- **Slater, *Fault-tolerant locating-dominating sets*, Discrete Mathematics 249 (2002), 179–189.** I could read the abstract and bibliographic record, but not the full paper. Its abstract discusses square-grid bounds; it does not settle whether the general-degree DET bound appears inside. [Publisher record](https://www.sciencedirect.com/science/article/pii/S0012365X01002448)
- **The complete TCS cubic paper** and **the complete Progress paper**, as described above.
- **The journal version** of the ERR paper, DOI 10.1142/S1793830925500491. The accessible arXiv version was sufficient for the characterization and cubic-bound checks, but I did not compare it with the journal text.
- **Seo–Slater (2015), *Fault tolerant detectors for distinguishing sets in graphs*.** The attempted full-text access failed.
- **Minimum 2-dominating sets in regular graphs**, DOI 10.1016/j.dam.2022.01.002. I did not examine its full text and did not use it in this review.

Accordingly, the following distinctions should be retained:

| Literature question | Finding |
|---|---|
| Are the cubic constants already known? | **Yes**, with the source-access qualifications above |
| Are the RED/ERR maximum-degree bounds elementary consequences of known characterizations? | **Yes** |
| Did Slater already state \(3n/(d+2)\), or the other general-degree bounds? | **GAP: not verified** |
| Did prior work already state the exact regular minima, including these exceptions, for every sufficiently large order? | **GAP: not located, and not excluded** |

The mathematical theorem is established by the arguments above. Its priority and full historical attribution remain open pending examination of the unavailable texts.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* This report is about a working note in Japanese with the results of AMR-2026-072; the note is not published, so the line numbers do not refer to a published file. After the report the attribution to Slater was corrected, and its proposals (the explicit chord, the direct estimate of N, the proof of the condition on degree sequences) were followed; ANS-652 is about these changes. The programs and logs written for the review are not included. In the title the number of the request was replaced; nothing else was changed. SHA-256 of the original report: `1f213998b5fcfc7dc973a50a30088df5e02521aa99a231f4953e247c0031b733`.
