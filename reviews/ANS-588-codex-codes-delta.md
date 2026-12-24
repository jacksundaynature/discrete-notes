# Referee report on identifying codes of bounded maximum degree

**Theorems A, B, and C are PROVED.** The DET inequality chain is valid, the two added construction conditions are sufficient, and the exclusion of \(\ell=2\) is correct. The cubic equality orders are exactly \(50,100,150,\ldots\).

The literature review remains **GAP / incomplete**, but I verified a relevant degree-dependent bound in Honkala–Karpovsky–Levitin through indexed manuscript text.

All line references below refer to the submitted `NOTE.md`.

| Requested item | Verdict |
|---|---|
| Theorem A: three universal lower bounds | **PROVED** |
| Theorem B: infinitely many connected regular equality examples | **PROVED** |
| Three-set lemma and its added restriction | **PROVED**, with the orbit details supplied below |
| DET construction with \(12\mid h\) | **PROVED** |
| Theorem C, including exclusion of \(\ell=2\) | **PROVED** |
| Cubic DET equality orders | **PROVED** |
| Literature completeness or priority | **GAP**; no priority conclusion |

## 1. Theorem A — PROVED

Put
\[
I(v)=N[v]\cap S,\qquad x_v=|I(v)|,\qquad H=G[S],\qquad s=|S|.
\]
The incidence count in line 32 is correct:
\[
T:=\sum_{v\in V(G)}x_v
=\sum_{u\in S}(\deg_G(u)+1)
\le(\Delta+1)s.
\tag{1}
\]

### RED:IC — lines 34

Every component of \(H\) has at least four vertices. Components of orders one and two violate domination or separation. On three vertices, the only connected possibilities are a path and a triangle; both fail the required separation.

For a component with \(t\ge4\) vertices and \(e\ge t-1\) edges,
\[
\sum_{u\text{ in component}}(x_u-2)
=2e-t
\ge t-2
\ge\frac t2.
\]
Thus
\[
T\ge2n+\frac s2.
\]
Combining with (1) gives
\[
\boxed{s\ge\frac{4n}{2\Delta+1}}.
\]

### DET:IC — lines 37–43

Every step of the requested chain is correct.

For signatures \(A,B\),
\[
\max\{|A\setminus B|,\ |B\setminus A|\}
=\max\{|A|,|B|\}-|A\cap B|.
\]
Consequently, signatures of size two are pairwise disjoint. If \(n_2\) counts **all vertices** with \(x_v=2\), then
\[
2n_2\le s.
\tag{2}
\]

If detectors \(u,v\) are adjacent, their signatures share \(u,v\). Therefore they cannot both have signature size at most three: one must have \(x\ge4\).

Let \(h\) count these high detectors, let their degrees in \(H\) be \(k_i\ge3\), and put
\[
K=\sum_{i=1}^h k_i.
\]
The remaining detectors have degree one or two in \(H\); write their counts as \(a,b\). They form an independent set in \(H\).

A high detector has at most one degree-one detector neighbor, since two such neighbors would have intersecting signatures of size two. Hence
\[
a\le h,\qquad a+2b\le K.
\]
It follows that
\[
s=h+a+b
\le h+\frac a2+\frac K2
\le\frac{3h+K}{2}.
\tag{3}
\]

Now set
\[
E=\sum_{\substack{u\in S\\x_u\ge4}}(x_u-3)=K-2h.
\]
Since \(K\ge3h\),
\[
3E-\frac{3h+K}{2}
=\frac52(K-3h)\ge0.
\]
Together with (3), this proves
\[
E\ge\frac s3.
\tag{4}
\]

Finally, the exact identity behind line 43 is
\[
T
=3n-n_2+E+
\sum_{\substack{v\notin S\\x_v\ge4}}(x_v-3).
\]
Thus
\[
T\ge3n-n_2+E
\ge3n-\frac s2+\frac s3
=3n-\frac s6.
\]
Applying (1) yields
\[
\boxed{s\ge\frac{18n}{6\Delta+7}}.
\]

There is no missing sign, reversed inequality, or omitted contribution in this chain.

### ERR:IC — line 45

Adjacent detectors cannot both have \(x=3\), because their signatures would have symmetric difference at most two.

Let \(b\) count detectors of degree two in \(H\), and let the other \(h\) detectors have degrees \(k_i\ge3\). Again put \(K=\sum k_i\). Then
\[
2b\le K,\qquad s=h+b\le h+\frac K2.
\]
Moreover,
\[
5(K-2h)-2\left(h+\frac K2\right)
=4(K-3h)\ge0.
\]
Therefore
\[
\sum_{u\in S}(x_u-3)=K-2h\ge\frac{2s}{5}.
\]
All non-detectors have \(x\ge3\), so
\[
T\ge3n+\frac{2s}{5}.
\]
Together with (1), this gives
\[
\boxed{s\ge\frac{15n}{5\Delta+3}}.
\]

## 2. Theorem B — PROVED

### The three-set lemma — lines 62–63

The lemma is correct when the layer requirements and the number of forbidden pair types are fixed as \(g\) grows.

The following details make the greedy argument explicit.

A pair type records its two layers and its displacement. For pairs within one layer, displacement must be interpreted **up to sign**:
\[
\delta\sim-\delta.
\]

First choose \(\sigma\) distinct positive-requirement layers. In each, insert the short orbit
\[
\bigl\{\{i,i+g/3,i+2g/3\}:0\le i<g/3\bigr\}.
\]
These triples partition that layer, contribute degree one at every point, and use only the same-layer pair type \(\pm g/3\). The added restriction guarantees that these pairs are permitted. Reserve this pair type before proceeding.

After subtracting these contributions, the remaining layer slots number a multiple of three. For each group of three slots, choose a base triple with positions \(0,p,q\).

There are only constantly many excluded values of \(p\). Once \(p\) is fixed, collisions involving \(q\) exclude solutions of equations of the forms
\[
q=c,\qquad q-p=c,\qquad 2q=c.
\]
The last form arises when same-layer differences are compared up to sign and has at most two solutions modulo \(g\). Thus only constantly many values of \(q\) are excluded.

For an ordinary orbit:

- require its three pair types to be distinct;
- exclude same-layer differences \(0\) and, when applicable, \(g/2\);
- exclude all previously used and forbidden pair types.

Every selected pair then has an orbit of length \(g\). Distinct pair types have disjoint pair orbits, so no pair occurs in two resulting triples. The triple orbit itself has length \(g\): a shorter orbit of a three-element set would have a stabilizer of order three, forcing three equally spaced points in one layer, whose pair types would coincide.

A full orbit contributes to each layer exactly the number of times that layer appears among its three slots. This proves both the prescribed degrees and the intersection condition.

**The added \(\pm g/3\) restriction is sufficient and substantive.** Without it, the statement fails, for example, for one layer with requirement one and those pairs forbidden: a translation-invariant partition into triples must consist of cosets of the subgroup of order three.

### Completing non-detector degrees — line 60

This step is correct. On a class of \(M\) non-detectors with signature size \(k\), use a simple \((d-k)\)-regular circulant, choosing parameters so that
\[
M>d-k,\qquad M(d-k)\equiv0\pmod2.
\]
These edges leave every signature unchanged.

### RED construction — line 65

The listed pairs are distinct and do not duplicate detector-leaf signatures.

Their incidences give:

- \(d-3\) external neighbors at each center;
- \(d-1\) external neighbors at each leaf.

The signature sizes are two and four. Distinct size-two signatures differ in at least two elements. A size-two signature contained in a size-four signature still has symmetric difference two, so containment is harmless here.

The counts are
\[
s=4h,\qquad n=(2d+1)h.
\]
Even, sufficiently large \(h\) allows degree completion. The pairs joining \(L0_i\) to \(L1_{i+1}\) connect successive detector stars. Hence the completed graph is connected and attains equality.

### DET construction — line 67

For \(d\ge4\), all three requirements are positive and
\[
R=(d-3)+(d-1)+(d-3)=3d-7\equiv2\pmod3.
\]
The lemma’s positive-layer hypothesis therefore holds.

The stated forbidden pairs have only the same-layer differences
\[
\pm1,\qquad h/2.
\]
For sufficiently large \(h\) divisible by twelve, none equals \(\pm h/3\).

The degrees are correct:
\[
\begin{array}{c|ccc}
\text{layer}&\deg_H&\text{pair incidences}&\text{triple incidences}\\ \hline
c&3&0&d-3\\
a&1&0&d-1\\
m&2&1&d-3
\end{array}
\]
Every detector consequently has degree \(d\).

The size-two signatures partition the detectors. Distinct size-three signatures intersect in at most one detector, as do size-two/size-three pairs. Size-four signatures have intersection at most two with other signatures; the new triples intersect them in at most one. These intersection bounds establish DET separation in every case.

The non-detector class sizes are
\[
M_2=\frac h2,\qquad M_3=\frac{(3d-7)h}{3}.
\]
Writing \(h=12t\) gives
\[
M_2=6t,\qquad M_3=4t(3d-7),
\]
both even. Thus **the added condition \(12\mid h\) is sufficient** for the parity requirements. Choosing \(h\) sufficiently large supplies the necessary size inequalities.

Finally,
\[
s=3h,\qquad n=\frac{(6d+7)h}{6},
\]
and the alternating \(c,m\) cycle ensures connectedness.

For \(d=3\), the previously reviewed \(50m\)-vertex connected covers supply the required family.

### ERR construction — line 69

For sufficiently large \(g\), the shifts \(0,1,3\) define a simple connected cubic bipartite graph. The detector graph is its subdivision.

The requirements are
\[
r(c)=r(c')=d-3,\qquad r(m^t)=d-2,
\]
with total \(R=5d-12\). At \(d=3\), \(R\equiv0\pmod3\); at \(d\ge4\), every layer has positive requirement. The lemma applies in either case.

No forbidden pair lies within one layer. The signature intersection bounds in line 69 are valid:

- distinct size-three signatures intersect in at most one element;
- size-three/size-four signatures intersect in at most two;
- distinct size-four signatures intersect in at most two.

Their symmetric differences are therefore at least three.

The non-detector count is
\[
M_3=\frac{(5d-12)g}{3}.
\]
Taking \(6\mid g\) makes this even. For sufficiently large \(g\), degree completion is possible, and
\[
s=5g,\qquad n=\frac{(5d+3)g}{3}.
\]
Connectedness follows already from the detector graph.

These constructions work for arbitrarily large admissible parameters, proving infinitude in Theorem B.

## 3. Theorem C and the cubic order corollary — PROVED

The characterization is understood under the stated hypothesis that \(S\) is already a code of the relevant type. The listed structural conditions alone are not intended to replace all separation requirements.

### DET necessity — lines 49–52

Equality in Theorem A forces equality throughout its proof. Hence:

1. Every detector has degree \(\Delta\) in \(G\).
2. Every non-detector has signature size two or three.
3. \(n_2=s/2\).
4. \(K=3h\), so every high detector has degree three in \(H\).
5. \(a=h\).
6. \(a+2b=K\).

The last equality excludes high-high edges. Since each high detector supports at most one leaf and there are exactly \(h\) leaves, each supports exactly one leaf. Its other two neighbors have degree two in \(H\).

Removing the leaves therefore leaves a finite simple graph in which every vertex has degree two, alternating between high detectors and degree-two detectors. Its components are even cycles.

A cycle of length two is impossible in a simple graph. For a cycle of length four, write its high vertices as \(c_0,c_1\) and its other vertices as \(m_0,m_1\). Then
\[
I(m_0)=\{m_0,c_0,c_1\},\qquad
I(m_1)=\{m_1,c_0,c_1\}.
\]
Both directional differences have size one, violating DET separation. Thus
\[
\ell\ge3.
\]

Finally, the size-two signatures are pairwise disjoint, and their total cardinality is \(2n_2=s\). They partition \(S\).

### DET sufficiency — line 54

Let \(h\) be the total number of high vertices in the described components. There are also exactly \(h\) leaves and \(h\) degree-two detector vertices. Consequently,
\[
s=3h,\qquad E=h=\frac s3.
\]
The partition condition gives \(n_2=s/2\), and the non-detector signature restriction eliminates the discarded positive excess. Thus
\[
T=3n-\frac s6.
\]
Since all detectors have degree \(\Delta\),
\[
T=(\Delta+1)s.
\]
These identities imply
\[
s=\frac{18n}{6\Delta+7}.
\]

### RED and ERR characterizations — lines 51 and 53

Both are also correct.

For RED, equality requires every detector component to be a four-vertex tree. The path fails separation between an endpoint and its neighbor, leaving precisely \(K_{1,3}\). All non-detectors have \(x=2\).

For ERR, equality requires all high detector degrees to equal three and all remaining detector degrees to equal two, with no high-high edges. Suppressing the degree-two vertices gives a cubic graph. Parallel edges are impossible: two subdivision vertices joining the same endpoints would have signatures with symmetric difference two. The underlying cubic graph is therefore simple. All non-detectors have \(x=3\).

In both cases, the stated conditions make the counting inequalities equalities, proving the converse for valid codes.

### Orders of cubic DET equality graphs — lines 26 and 56

Since
\[
\gcd(18,6\Delta+7)=1,
\]
equality implies
\[
6\Delta+7\mid n.
\]
At \(\Delta=3\), this gives \(25\mid n\). A cubic graph has even order, so
\[
50\mid n.
\]

Conversely, the previously reviewed connected covering construction supplies a cubic equality graph on \(50m\) vertices for every \(m\ge1\). Therefore the possible positive orders are exactly
\[
\boxed{\{50m:m\ge1\}}.
\]

## 4. Computational verification

**NUMERICAL — exact finite checks within the stated ranges.**

All fourteen entries in `SHA256SUMS` matched, including a final recheck after execution.

The unmodified `run_checks.sh` completed with exit status zero and printed `ALL CHECKS PASSED`. It reported:

- all 42 supplied graphs, covering each code type and every \(d=3,\ldots,16\), were simple, regular, connected, valid, and attained equality;
- all 42 one-detector deletion controls failed;
- no structural exceptions among those graphs or the two additional 50-vertex graphs;
- no violations among the 188 random minimal codes or the reported optimization outputs.

The random experiments are supporting evidence, not a proof of universality.

I also wrote `independent_check.py`, importing none of the supplied programs. It reconstructed signatures directly from the edge lists and checked **2,466,300 unordered vertex pairs** across the 42 supplied examples, with no failures.

It separately implemented the literal constructions of lines 65–69. Its triple search uses actual translated pairs rather than the supplied difference-table implementation.

| Type | Degrees checked | Layer sizes used | Resulting orders |
|---|---|---|---|
| RED | \(3,\ldots,8\) | \(12\) | \(84,108,132,156,180,204\) |
| DET | \(4,\ldots,8\) | \(12,12,12,12,24\) | \(62,74,86,98,220\) |
| ERR | \(3,\ldots,8\) | \(12,12,12,12,12,24\) | \(72,92,112,132,152,344\) |

Every constructed graph passed the full all-pairs definition, regularity, connectedness, and equality checks. This matters because the supplied DET generator uses a different layer decomposition and matching from line 67.

These are independent implementations, **not blind checks**: I inspected the submitted note and programs before writing them.

Reproduction files in the working folder are:

- `independent_check.py`
- `independent_check.log`
- `supplied_checks.log`

The environment rejected `nice` priority adjustment. The invoked command nevertheless continued execution and completed successfully; no workaround for priority adjustment was attempted.

## 5. Literature — verified findings and remaining GAP

The searches were performed on **2026-12-24**, between recorded clock readings **20:44:40 JST** and **20:47:52 JST**, with follow-up searches afterward.

**Verified attribution.** Jean–Seo’s Theorem 11 proves the cubic RED bound \(4/7\), and the following construction gives infinitely many cubic equality examples. Their ERR Theorem 4.3 proves \(5/6\), and Theorem 4.4 supplies an infinite equality family. The attributions in lines 15 and 17 are correct. [RED source](https://arxiv.org/pdf/2112.01685), [ERR source](https://arxiv.org/pdf/2204.11362).

**Relevant HKL result verified from indexed manuscript text.** Definition 2 requires
\[
|I(v)|\ge t+1,\qquad |I(u)\triangle I(v)|\ge2t+1.
\]
Thus its \(t=1\) model requires two-domination, whereas the present ERR definition requires three-domination. The indexed Theorem 11 gives, for \(d\)-regular graphs, a bound whose \(t=1\) specialization is
\[
|C|\ge\frac{30n}{10d+11}.
\]
This is a genuine degree-dependent bound for a related model; it is weaker than the present ERR bound. The indexed proof also uses low/high signature classes and incidence counting. Direct access to the complete manuscript remained unavailable, so this is a verified passage rather than a full-paper audit. [Indexed manuscript](https://www.academia.edu/79910869/On_robust_and_dynamic_identifying_codes).

Ray and coauthors’ INFOCOM manuscript, Section V, Definition 1 and Theorem 3, likewise treats robustness through signature symmetric difference at least \(2r+1\). Its displayed condition does not impose the present ERR three-domination requirement. This confirms the need to distinguish robustness conventions when comparing bounds. [Author-hosted manuscript](https://people.bu.edu/staro/robust-location.pdf).

Searches included the exact HKL title and DOI; the three Jean–Seo arXiv identifiers; combinations of identifying-code terminology, maximum degree, and the proposed constants; OEIS-indexed searches; and searches directed at trureturing and Left to Solve issues/PRs. Direct reopening of the previously cited trureturing issue and PR failed during this review.

**GAP — completeness and priority.** These searches do not establish that the three bounded-degree formulas, constructions, or equality classifications are new. Line 82 should be updated to mention the verified HKL related bound and its different domination convention. No claim of priority, or of absence from the remaining literature, is justified by this review.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note in Japanese, `NOTE.md`, and the files that came with it. The note is not included, and the line numbers refer to it. Theorems A, B and C of the note are Theorems 1, 2 and 3 of [AMR-2026-054](../papers/fault-tolerant-identifying-codes-degree/paper.md), and the three-set lemma is Lemma 5. The published text states the bound of Honkala, Karpovsky and Levitin, as the report asks. After the report, one data file with a graph of the project trureturing was removed, `structure.py` was changed to work without it, the name of the program folder was changed in `dump.py` and `run_checks.sh`, and `check_text.py` and `extract_table.py` were added. Version 2 added a Lean proof of Theorem 1, which this report does not cover. The programs of the review are not included. In this copy a request number and the name of an internal folder were removed or replaced; nothing else was changed. SHA-256 of the original report: `2cd65452ca9d731f830542b476de919c6a1e7ea38c2f8322237fd80627809dd6`.
