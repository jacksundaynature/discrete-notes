# Referee report: identifying codes and locating-dominating sets in regular graphs

**Overall verdict: PROVED, with finite computational dependencies and the clarifications below.** I found no counterexample or substantive mathematical error in the stated formulas. The LD parity exception is necessary with exactly the stated parity. The finite verification covers every case assigned to it.

**Novelty remains unresolved.** Several ingredients and special cases are known. I did not find the full two-parameter theorem in the literature searched, but that does not establish priority.

All line references below refer to `NOTE.md`, unless another file is named. This review concerns simple graphs that may be disconnected, as stipulated in line 7.

| Item | Verdict |
|---|---|
| ID and LD definitions, lines 9–10 | **PROVED / CORRECT** |
| Four formulas and lower bounds, lines 15–40 | **PROVED**, using the constructions below |
| LD parity exception, lines 22 and 38 | **PROVED** |
| Lemma 0, lines 55–60 | **PROVED** |
| Lemmas 1–3 and detector-degree completion, lines 62–76 | **PROVED**, with details supplied below |
| Zverovich–Zverovich condition, line 78 | **PROVED / correctly quoted** |
| Section 4.1 | **PROVED** |
| Section 4.2 | **PROVED, computer-assisted** |
| Section 4.3, Case I | **PROVED**, with omitted explanations supplied below |
| Section 4.3, Case II | **PROVED**, with omitted capacity estimate supplied below |
| Section 4.4 | **PROVED** |
| Corollaries and displayed special values | **PROVED** |
| Numerical assertions in Section 6 | **Reproduced over the stated ranges** |
| Claim that the full answer is new | **GAP: priority not established** |

## 1. Definitions and lower bounds

**Lines 9–10 — CORRECT.** ID uses closed neighbourhoods and separates every vertex. LD requires distinct, nonempty neighbourhoods only for vertices outside the code. For those vertices,
\[
N(v)\cap S=N[v]\cap S.
\]
Thus the use of open neighbourhoods in the LD definition makes no difference. These definitions agree with the literature. [Foucaud–Perarnau](https://arxiv.org/pdf/1103.3756), [Slater](https://doi.org/10.1016/S0012-365X(01)00244-8)

The optimization is over graphs as well as codes. The formulas do **not** assert that every regular graph has an optimal code of the displayed size.

**Lines 35–37 — PROVED.** In the sparse case, double counting gives
\[
\sum_{v\in V(G)}|N[v]\cap S|=(d+1)s
\]
for ID, and
\[
\sum_{v\notin S}|N(v)\cap S|=ds-2e(G[S])
\]
for LD.

In the dense case, write \(\Gamma=\overline G\). Then
\[
N_G[v]\cap S=S\setminus(N_\Gamma(v)\cap S).
\]
The same identity holds with \(N_G(v)\) when \(v\notin S\). Consequently, the complement traces must be distinct and different from \(S\); the empty trace is allowed.

For \(q\) distinct subsets, allowing the empty set, the total size is at least \(w(s,q-1)\). For LD there are only \(2^s-1\) permitted traces because \(S\) is forbidden. This proves all four necessary inequalities in the table.

For ID, the missing explicit capacity condition in the dense formula is harmless: its weight inequality already forces enough subsets, and the stronger exclusion needed by the construction is proved in Lemma 2.

## 2. The LD parity exception

**Lines 22 and 38 — PROVED.**

Suppose
\[
n-s=2^s-1.
\]

In the sparse case every nonempty subset occurs, so
\[
ds-2e=s2^{s-1}.
\]
Since the relevant \(s\) is at least two, the right side is even. Therefore \(ds\) must be even. The obstruction is precisely that \(d\) and \(s\) are odd.

In the dense case every subset except \(S\) occurs, so
\[
Ds-2e=s2^{s-1}-s.
\]
Thus \((D+1)s\) must be even. The obstruction is precisely that \(D\) is even and \(s\) is odd.

A one-vertex LD code cannot occur in the parameter range of the theorem, so restricting the stated exception to odd \(s\ge3\) is correct. No other parity obstruction arises from this calculation. Lemma 2 below proves that parity can be accommodated away from this saturated case.

In particular, the dense obstruction gives the stated failure of \(s=3\) for \((d,n)=(5,10)\).

## 3. Lemma 0

**Lines 55–60 — PROVED.**

Put \(t=\lfloor(n-1)/2\rfloor\).

For sparse ID, the number of non-detector traces is at most \(t+2\). For \(t\ge4\),
\[
\binom t2\ge t+2,\qquad 2(t+2)\le3t\le Dt.
\]
Thus pair traces suffice at \(s=t\). The only remaining admissible case with \(t=3\) is \(D=3,n=8\), giving exception \((\alpha)\).

For dense ID:

- If \(n\) is odd, \(m=t\), and pairs have total size \(2t\le(D-1)t\).
- If \(n\) is even and \(D\ge4\), \(m=t+1\), and
  \[
  2(t+1)\le3t\le(D-1)t.
  \]
- If \(D=3\), admissibility makes \(n\) even. The general weight bound gives
  \[
  2(n-1)-s\le3s,
  \]
  so \(s\ge\lceil(n-1)/2\rceil=n/2\). At \(s=n/2\), the proposed trace family exists at the level of weights. This is exception \((\beta)\).

For LD, at most \(t+2\) nonempty traces are required. Singletons followed by pairs give weight at most \(t+4\le3t\). In the dense case these traces are proper subsets. Finally,
\[
n\le2t+2<2^t+t-1,
\]
so \(t\) is not excluded by the parity exception.

The proof establishes exactly the bounds on \(m\) subsequently used.

## 4. Lemmas 1–3 and degree completion

### Lemma 1

**Lines 62–63 — PROVED.**

If a selection is not of maximum total weight, some occupied level \(k\) has a vacant position at level \(k+1\). Replace any selected \(k\)-set by an unused \((k+1)\)-set. Containment between these two sets is unnecessary. Each replacement increases the weight by one, and iteration reaches a maximum selection.

Hence every integer between `lo` and `hi` is attainable.

### Lemma 2(i): the ID upper condition

**Lines 65–68 — PROVED.**

For sparse ID, let \(M=2^s-1-s\). The maximum-weight function satisfies
\[
f(s+1)=s^2,\qquad f(M)=s2^{s-1}-s.
\]
Concavity therefore gives
\[
f(m)\ge\frac{s(m+s-1)}2=\frac{s(n-1)}2\ge Ds.
\]
Exception \((\alpha)\) is correctly handled by \(f(4)=13\ge12\).

For dense ID, \(M'=2^s-2-s\), and the stated endpoint inequalities give
\[
f(m)\ge\frac{s(m+s-3)}2
       =\frac{s(n-4)}2
       \ge(D-1)s.
\]

The capacity argument excluding the full set is important and correct. The necessary inequality initially gives \(n\le2^s\). Equality would imply
\[
s2^{s-1}=w(s,2^s-1)\le Ds,
\]
hence \(D\ge n/2\), contrary to \(n\ge2D+2\). Thus \(n\le2^s-1\), exactly the required \(m\le M'\).

For exception \((\beta)\),
\[
f(s-1)=(s-1)^2\ge2s\qquad(s\ge4).
\]

### Lemma 2(ii): the LD upper condition

**Line 69 — PROVED.**

In both regimes, the maximum-weight function satisfies
\[
\mathrm{hi}\ge\frac{sm}{2}.
\]
Choose the least \(e\ge0\) with \(Ds-2e\le\mathrm{hi}\).

If \(e>0\), then
\[
Ds-2e\ge\mathrm{hi}-1.
\]
Therefore the lower bound is automatic whenever \(\mathrm{lo}<\mathrm{hi}\).

Here \(s\ge3\), and the permitted size range contains at least two levels. Since \(m>0\), equality \(\mathrm{lo}=\mathrm{hi}\) occurs only when every available subset is selected. In that case the parity calculation in Section 2 gives exactly the exception already removed.

The edge-capacity estimate is also valid:
\[
2e\le Ds-\frac{sm}{2}+1
   \le\frac{s(s-1)}2+1
   \le s(s-1).
\]
The middle inequality follows from \(m\ge2D+1-s\), valid in both regimes with their respective definitions of \(m\).

### Lemma 3 and the graph on \(S\)

**Lines 71–74 — PROVED.**

The exchange proof preserves all level counts and distinctness. If two point degrees differ by at least two, an exchange reduces their squared-degree sum strictly. Termination gives degrees differing by at most one.

For LD, the required degrees of \(H\) consequently differ by at most one, have sum \(2e\), and lie between \(0\) and \(s-1\).

The “well-known” graphicality assertion can be justified without another citation. Among simple graphs on \(s\) vertices with \(e\) edges, minimize the squared-degree sum. If two degrees differ by at least two, move an edge from the higher-degree vertex to the lower-degree vertex using a neighbour absent from the latter’s neighbourhood. This decreases the sum, a contradiction. Thus an almost regular graph with the required degree multiset exists.

**Lines 75–76 — PROVED.** After the incidences with \(S\) and \(H\) are fixed, the outside vertices need degrees \(D-|A|\). Their total is even because \(nD\) is even and the already assigned degrees remove an even total. Their graphicality is the only remaining requirement.

## 5. Zverovich–Zverovich and Section 4.1

**Line 78 — CORRECT.** The exact sufficient condition used is:

> An integer sequence with even sum, with every entry in \([b,a]\), where \(a\ge b\ge1\), is graphical if
> \[
> N\ge\frac{(a+b+1)^2}{4b}.
> \]

This is Theorem 6 of I. E. Zverovich and V. E. Zverovich, *Contributions to the theory of graphic sequences*, **Discrete Mathematics 105 (1992), 293–303**. [Original paper](https://citeseerx.ist.psu.edu/document?doi=60edc4e4720b2f722d6926a50da8bd83efa33155&repid=rep1&type=pdf)

There is no missing strict inequality or additional parity hypothesis. Positive lower bound \(b\) is essential; zeros must first be removed when necessary.

For completeness, this version follows directly from Erdős–Gallai. The assumed bound implies \(N\ge a+1\). For \(k\le b\), the Erdős–Gallai right side is \(k(N-1)\ge ka\). For \(k>b\), it is at least
\[
k(k-1)+(N-k)b,
\]
which is at least \(ka\) because
\[
k(a+b+1-k)\le\frac{(a+b+1)^2}{4}\le Nb.
\]

**Lines 84–88 — PROVED.** The lower degree bound and outside-order bounds are correct:
\[
b\ge\frac{D+1}{3},\qquad
N\ge
\begin{cases}
(4D+4)/3,&\text{sparse},\\
(4D+7)/3,&\text{dense}.
\end{cases}
\]
For fixed \(a\),
\[
h(b)=\frac{(a+b+1)^2}{4b}
\]
is convex on \(b>0\), so the endpoint checks suffice. All four displayed endpoint inequalities hold for \(D\ge3\).

## 6. Section 4.2: coverage and program audit

**Lines 90–93 — PROVED, computer-assisted.** The computed range is sufficient.

From \(3s\ge2D\) and \(s\le11\), one gets \(D\le16\). There is also a simple explicit order bound, which should be added to line 91. Since
\[
w(s,q)\ge2q-s,
\]
the four formulas imply
\[
\begin{array}{c|c}
\text{case}&\text{necessary order bound}\\ \hline
\text{sparse ID}&2n\le(D+2)s\\
\text{dense ID}&2n\le(D+1)s+2\\
\text{sparse LD}&2n\le(D+3)s\\
\text{dense LD}&2n\le(D+3)s+2.
\end{array}
\]
Consequently **\(n\le105\)** throughout this finite part.

The supplied `check.py finite` reports 1,150 cases. Four lie outside the declared dense regime because its dense loop starts at \(n=2D+1\), rather than \(2D+2\):

| Kind | \(D\) | \(n\) | \(s\) |
|---|---:|---:|---:|
| ID | 4 | 9 | 4 |
| LD | 4 | 9 | 3 |
| ID | 6 | 13 | 4 |
| LD | 6 | 13 | 4 |

This is harmless extra coverage. There are **1,146 actual cases**.

My independent enumeration used the theorem’s one-sided formulas, including the parity exclusion, rather than `build.least` to select \(s\). It independently generated level counts, respected the proper-subset restriction in dense ID, and checked every Erdős–Gallai inequality. It found precisely those 1,146 cases, with maximum actual order \(96\), and exactly one residual failure:
\[
(\mathrm{ID},\text{dense},D,n,s)=(\mathrm{ID},\text{dense},3,8,4).
\]

Thus neither the original loop termination nor its candidate-selection routine hides an omitted family.

The checker tests degree sequences, rather than every balanced set family. That is sufficient: balancing preserves level counts, so it preserves the outside residual-degree multiset.

The explicit graph in line 93 is simple and 4-regular. Its closed signatures on \(S=\{0,1,2,3\}\), in vertex order, are
\[
\{0\},\ \{1,2\},\ \{1,2,3\},\ \{2,3\},\
\{0,1\},\ \{0,1,3\},\ \{0,1,2,3\},\ \{0,2,3\}.
\]
They are nonempty and distinct. This closes the sole exception to the standard construction.

## 7. Section 4.3, Case I

**Lines 96–103 — PROVED.** The following explanations should be incorporated.

### Why \(s-1\) fails by weight

At \(s-1\), the required number of nonempty variable traces is \(m+1\).

In Case I, these traces fit into pairs for ID, or singletons and pairs for LD. These levels are permitted in the dense constructions as well, since \(s-1\ge11\). Their number is far below the full subset capacity, so the LD parity exception cannot apply.

Thus \(s-1\) fails because of the weight inequality, exactly as required in lines 99–100.

### ID adjustment

The failed inequality is
\[
2(m+1)>K(s-1).
\]
Since all quantities are integral,
\[
T=Ks\le2m+K+1.
\]
Therefore
\[
x=T-2m,\qquad 0\le x\le K+1.
\]
The same failed inequality gives
\[
m\ge\frac{K(s-1)-1}{2}\ge\frac{11K-1}{2}\ge K+1,
\]
because \(K\ge2\). Hence enough pairs can be replaced by triples. Triple capacity is ample:
\[
x\le K+1\le1.5s+1<\binom s3.
\]

### LD adjustment

Lemma 0 gives \(m\ge s\), so the minimum configuration has weight \(2m-s\). Failure at \(s-1\) gives
\[
2(m+1)-(s-1)>D(s-1),
\]
hence
\[
x=Ds-(2m-s)\le D+2.
\]
Also,
\[
m-s\ge\frac{(D-1)s-D-2}{2}
      \ge\frac{11D-14}{2}\ge D+2.
\]
Thus the required replacements are possible and attain \(Ds\) with \(e=0\).

The stronger displayed assertion \(m\ge2s-2\) follows from the same inequality using \(D\ge3\).

### Residual graphicality

For \(D\ge4\), the remaining degrees lie in \([D-3,D]\), and
\[
\frac{(2D-2)^2}{4(D-3)}
 =D+1+\frac4{D-3}
 \le D+5.
\]
The lower bounds on \(m\) in line 102 exceed this requirement.

For \(D=3\):

- Sparse ID leaves only degrees zero and one, with an even number of ones.
- Dense ID has \(s=n/2\), \(m=s-1\), and exactly two triple traces. There are \(s-3\ge9\) pair traces. The special outside vertex has residual degree three or two; connect it to that many degree-one vertices and match the remaining ones.
- LD has at least \(s\ge12\) positive residual degrees, because all singleton traces remain. Removing zeros leaves a sequence in \([1,3]\), more than sufficient for the condition \(N\ge25/4\).

These arguments validate every subcase.

## 8. Section 4.3, Case II

**Line 105 — PROVED.** One omitted capacity estimate should be made explicit.

Failure of the Case I capacity condition gives
\[
m\ge
\begin{cases}
\binom{s-1}{2},&\mathrm{ID},\\[1mm]
\binom s2,&\mathrm{LD}.
\end{cases}
\]
The minimum-weight bound then implies \(K\ge s-2\) for ID and \(D\ge s-2\) for LD. In particular, \(D\ge10\).

Moreover,
\[
m\le\frac{T+s}{2}\le\frac34s^2+\frac12s.
\]
For \(s\ge12\),
\[
\frac34s^2+\frac12s
 \le\binom s2+\binom s3.
\]
Therefore the minimum configuration really does use sets of size at most three. This is the justification missing from the sentence “the minimum configuration has size at most three.”

The other needed capacity estimate,
\[
m\le\binom s4,
\]
also holds. Hence a configuration using only four-sets exists and has weight \(4m\). Finally,
\[
4m\ge2(s-1)(s-2)\ge\frac32s^2\ge T.
\]
Lemma 1, restricted to sizes at most four, therefore attains \(T\). For LD this proves \(e=0\).

The residual degrees lie in \([D-4,D]\), and
\[
\frac{(2D-3)^2}{4(D-4)}
 =D+1+\frac{25}{4(D-4)}
 \le D+3
 \le1.5s+3
 \le\binom{s-1}{2}
 \le m.
\]
Thus Zverovich–Zverovich applies.

There is no missing infinite family between Cases I and II.

## 9. Small complement degrees and corollaries

**Lines 107–114 — PROVED.**

For \(D=0\), every closed neighbourhood of \(G=K_n\) is identical, so ID is impossible; LD is \(n-1\).

For \(D=1\), the complement is a perfect matching. ID permits at most one empty complement trace, forcing \(s\ge n-1\). For LD, both endpoints of a matching edge cannot be outside \(S\), giving \(s\ge n/2\). The proposed choices attain both bounds.

For \(D=2\), the cycle constructions work. The following explains their general validity.

- **ID:** On an odd component, passing to the distance-two cycle is legitimate. Two equal singleton traces correspond to a pattern \(0,1,0\) in this cycle. Empty traces correspond to adjacent zeros. Thus one-runs of length at least two, isolated zeros, and at most one zero-run of length two give distinct traces. The triangle component in the even-order construction contributes no empty trace. The stated zero counts give exactly \(\lceil2(n-1)/3\rceil\) detectors.
- **LD:** In each block `axPxa`, the two `a` positions have different singleton traces and `P` has a two-element trace. The tails \(B_r\) preserve uniqueness across block boundaries, and the terminal `o` creates at most one empty trace. There are \(2q+\lceil2r/5\rceil\) detectors. For \(n\ge7\), there are at least three detectors, so traces of size at most two are proper subsets of \(S\), ensuring domination in \(G\). The separate \(n=6\) construction is valid.

**Corollary 1, lines 24–25 — PROVED.** Both threshold calculations are correct. For LD, the strict inequality
\[
n-s\le\binom{s+1}{2}<2^s-1\qquad(s\ge3)
\]
explicitly rules out the parity exception.

The additional sparse hypothesis is redundant under either stated strict threshold when \(d\ge3\): each threshold implies \(n>2d\).

**Lines 27 and 29 — PROVED.** The displayed exception values and the formulas for \(d=n-2,n-3\) agree with the theorem and the verified constructions.

## 10. Computational verification

The supplied `run_checks.sh` completed with **exit status 0** and printed **`ALL CHECKS PASSED`**.

| Check | Observed result |
|---|---|
| Exhaustive regular-graph search | 38 ID/LD values from 19 parameter pairs; zero differences |
| Formula comparison, \(n\le90\) | 5,590 cases; zero differences |
| Supplied finite residual check | 1,150 cases; exactly the stated exceptional residual sequence |
| Constructed graphs, \(7\le n\le44\) | 1,102 cases; exactly the stated construction failure |
| Small complement degrees, \(n\le200\) | 586 cases; zero failures |
| Large-case constructions, \(12\le s\le22\) | 7,099 cases: 2,409 in I and 4,690 in II; zero failures |
| Corollary 1 check | 2,550 cases; zero differences |
| Lemma 0 check | 6,266 cases; zero violations |

I audited the exhaustive enumeration. Fixing \(N(0)=\{1,\ldots,d\}\) preserves coverage up to relabelling, and the recursion enumerates the remaining regular graphs. The ID and LD predicates implement the stated definitions.

The supplied formula comparison uses the two-sided necessary conditions in `pred.py`; it is a consistency check, not independently a proof of attainability.

My additional program, `audit.py`, produced:

- **1,146 actual finite cases**, with exactly the same single residual failure.
- **29,107 formula/setup comparisons** over admissible parameters with \(4\le n\le200\), excluding nonexistent complete-graph ID codes; zero differences.
- Independent validation of all **1,102 constructed graphs**, using the author’s constructor and a separately written graph predicate; only the stated exceptional construction failed.
- Independent validation of **1,262 saved certificate rows**, representing **1,261 distinct** \((\text{kind},d,n)\) instances. These cover every claimed admissible instance for \(4\le n\le44\).
- Verification of all **14 frozen manifest entries**, with zero mismatches.

The annealing search itself was **not rerun**. Its saved graph certificates were checked directly for simplicity, regularity, code size, domination and separation.

The “one detector less” control checks one particular smaller subset in each constructed graph. It does not establish minimality; the mathematical lower bounds do that.

## 11. Literature and priority

The searches and source inspection were performed on **2026-12-24**, with JST clock readings from **23:46:02 to 23:51:15**.

### Confirmed overlap

1. **Karpovsky–Chakrabarty–Levitin, 1998.** The ordinary ID lower bound \(2n/(d+2)\) is established prior work. Their matrix counting also considers stronger bounds based on distinct column weights. The accessible extraction loses some equations, and PDF screenshots failed, so precise equation-level attribution should use a readable copy. Their Section IV constructs optimal graphs without prescribing regularity; it does not establish the present theorem. [Original paper](https://citeseerx.ist.psu.edu/document?doi=c2058ef3222acdfbb4ee1dc8f38f2e49eb7fcdf9&repid=rep1&type=pdf)

2. **Slater.** A precise source for the regular-graph LD bound is *Fault-tolerant locating-dominating sets*, 2002, Theorem 2, as explicitly identified by Bousquet–Deschamps–Lehtilä–Parreau, Lemma 15. This is more precise than attributing the numerical bound only to Slater’s earlier foundational papers. [Bousquet et al.](https://arxiv.org/pdf/2112.01910)

3. **Stanton, arXiv:1102.2643.** Lemma 6.4 uses the same small-subset weight counting principle. Theorems 6.5 and 6.6 give constructions at special cumulative-binomial parameters; Theorem 6.6 allows an almost regular alternative. They do not state the full present \((d,n)\) result. [Stanton, Chapter 6](https://arxiv.org/pdf/1102.2643)

4. **Exact equality in the ID bound.** The reference numbered [10] in Foucaud–Perarnau is Foucaud’s **2009 master’s thesis**, *Identifying codes in special graph classes*. Section 3.2 characterizes equality in the unrounded bound: subdivide a simple \(d\)-regular graph on the code vertices, then add edges among the subdivision vertices. Regularity requires a \((d-2)\)-regular completion there. This is established overlap, but does not settle rounded optima for all parameters. [Foucaud’s thesis, Section 3.2](https://perso.limos.fr/ffoucaud/Publications/MastersThesis/memoire_master2_florent_foucaud_codes_identifiants_2009.pdf)

5. **Gafur–Saputro, 2021.** Theorem 1 gives LD \(=n/2\) for \((n-2)\)-regular graphs. Theorem 2 gives
   \[
   \gamma_{\rm LD}(\overline{C_n})=\left\lceil\frac{2n-2}{5}\right\rceil
   \quad(n\ge7).
   \]
   Together with the complement counting lower bound, this already determines the minimum over \((n-3)\)-regular graphs for \(n\ge7\). These special LD formulas should therefore be presented as recovered known results. The publisher’s direct page failed, but indexed text and the accessible transcription supplied the theorem statements and proofs. [Gafur–Saputro](https://doi.org/10.1155/2021/8147514), [accessible transcription](https://www.academia.edu/100012975/On_Locating_Dominating_Set_of_Regular_Graphs)

6. **Junnila–Laihonen–Lehtilä, 2018.** *On Regular and New Types of Codes for Location-Domination* studies ordinary LD and stronger variants, particularly in rook graphs and binary Hamming spaces. “Regular” in this title distinguishes ordinary location-domination from stronger code types. Its stated scope is not the present optimization over all regular graphs. [Repository copy](https://www.utupub.fi/bitstream/10024/155895/1/On%20Regular%20and%20New%20Types%20of%20Codes%20for%20Location-Domination.pdf)

### Limits of the search

I searched combinations of “identifying code,” “locating-dominating,” “regular graphs,” “minimum,” “order,” and “extremal,” inspected the cited arXiv material and Foucaud’s publication links, and checked the named local public papers and earlier reviews.

I also searched OEIS-indexed pages, trureturing issues, and Left to Solve pull requests. These searches did not identify the full theorem. Relevant trureturing material included the previously known fault-tolerant cubic result, rather than this ordinary ID/LD classification. [trureturing issue 19618](https://github.com/the-omega-institute/trureturing/issues/19618)

The full Charon–Hudry–Lobstein paper *Extremal cardinalities for identifying and locating-dominating codes in graphs* was not successfully obtained. A GitHub code-search attempt was rejected for invalid arguments, so I do not count it as a completed repository-wide code search.

Accordingly:

- **PROVED:** the mathematical theorem, including its finite computational component.
- **GAP:** any assertion that the full theorem or the corollary thresholds are new.
- **No WRONG mathematical item found.**

Before publication, add the finite bound \(n\le105\), distinguish the 1,146 genuine cases from the four extra boundary checks, expand the two omitted arguments in §4.3, and replace the incomplete special-case literature discussion with the confirmed overlap above.

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a working note in Japanese, `NOTE.md`, and the files that came with it. The note is not included, and the line numbers refer to it. Its theorem is Theorem 1 of [AMR-2026-064](../papers/identifying-codes-regular-graphs/paper.md), its Corollary 1 is Corollary 2, and its Lemmas 0, 1, 2, 3, 4 are Lemmas 3, 4, 5, 6, 7. Its Sections 1 to 3, 4.1 to 4.3 and 6 have the same numbers in the paper; its Section 4.4 is Section 5, and its Section 5 is Section 8. The clarifications that the report asks for were made: the bound n ≤ 105 and the count of 1146 cases in Section 4.2, the omitted arguments in Section 4.3, and the known special cases in Section 8. The programs were in a folder `src`, which is `programs` here, and the saved codes of the search are `data/codes.txt`. The changes were checked in a confirmation review, [ANS-630](ANS-630-codex-064-confirm.md). The program `audit.py` of the review is not included. The request number in the title was replaced, the name of an internal folder was removed, and a link to a local file was replaced by the name of the file; nothing else was changed. SHA-256 of the original report: `bc41590d5b481e39974480d6aca9c15e8e5ea65564d57287ab50633d445cf4de`.
