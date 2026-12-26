**Review of a second working note for AMR-2026-079: identifying codes, and a partial result for ERR:LD**

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a working note in Japanese for [AMR-2026-079](../papers/exact-range-fault-tolerant-locating-dominating/paper.md) that is not published; the numbers of lines, sections and statements refer to that note. Theorem 1 of the note is Theorem 3 there; Theorem 2 of the note is contained in Theorem 2 there and does not appear. The programs and result files of the reviewer are not included. In this copy the title is replaced. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `5ba9695bece9e92edc43035828bef8a066635e153c5ec929eed84b68ead55488`.

**Verdict:** Theorem 1 is **PROVED**. Theorem 2 is **PROVED with the local correction and omitted arguments supplied below**. The frozen note **NEEDS FIX**, principally because its list of local ERR:LD conditions omits one forbidden three-trace. This omission does not invalidate the construction: the unused pairs already exclude that trace.

| Requested item | Verdict |
|---|---|
| 1. Theorem 2, especially even \(s\), \(\delta=3,4\) | **PROVED**, with details supplied below; the local-condition list **NEEDS FIX** |
| 2. Weakened intersections for Theorem 1 | **PROVED** |
| 3. Certificate types and all 111 certificates | **PROVED**, using the verified finite certificates |
| 4. Simpson and BHP applications | **ADEQUATE**; all required hypotheses hold |
| 5. Programs and stated coverage | **ADEQUATE** for the runner and stated successful computations; standalone failure status **NEEDS FIX** |
| 6. Literature | The cited existence statements were verified; no novelty conclusion is made |

Line references below are to frozen `NOTE.md`, unless another file is named.

All 11 entries of `SHA256SUMS` matched. The manifest hash is
```text
6f7d3ddcbaa399bc662b46c578a18340494fc50aacf1616d416273333ccc33d5
```

The submitted runner returned **0**, printed `ALL CHECKS PASSED`, and produced output byte-identical to the frozen output.

**Independence limitation:** I read the submitted note before completing all derivations. This is therefore an informed referee audit, rather than a fully blind derive-before-reading review. The certificate checker independently constructs \(H\) and imports no submitted Python module. For the ERR numerical checks, I reused the submitted constructor but independently checked its witnesses.

---

**1. Theorem 2: the local conditions — GAP, repaired**

Lines 41–43 give the intended local conditions. The degree-three condition for a **three-trace** is incomplete.

For a detector \(x\) of degree three in \(H\), a three-trace \(A\) must satisfy both
\[
A\ne B_x
\]
and
\[
\neg\bigl(x\in A\ \text{and}\ |A\cap B_x|\ge2\bigr).
\]
Line 43 states only the second condition.

Indeed, the mixed ERR:LD requirement is
\[
|(B_x\triangle A)\setminus\{x\}|\ge2.
\]
If \(A=B_x\), the left side is zero.

There is a concrete counterexample to treating lines 41–43 alone as sufficient. Let
\[
H_1=C_{81}
\]
in its ordinary cyclic order, add \(w=81\), and add edges \(w0,w1\). Take
\[
A=B_0=\{1,80,81\}.
\]
This single three-trace satisfies the listed degree-two restrictions and the stated degree-three restriction. Nevertheless, its mixed difference with detector \(0\) is zero.

This is **not a counterexample to Theorem 2**. In the actual construction, \(\{1,80\}\) is an unused distance-two pair of \(H_1\), so \(A\) cannot be a triangle in the decomposition.

A corrected local table is:

| Detector degree in \(H\) | Three-trace \(A\) | Four-trace \(A\) |
|---|---|---|
| 2 | \(B_u\not\subseteq A\) | \(B_u\cup\{u\}\not\subseteq A\) |
| 3 | \(A\ne B_x\), and not \(x\in A,\ |A\cap B_x|\ge2\) | \(B_x\not\subseteq A\) |

Together with the detector–detector conditions and the stated trace-intersection conditions, these suffice directly from the ERR:LD definition.

**Required edit:** add \(A\ne B_x\) to line 43 and explain why the unused pairs enforce it for the initial triangles.

---

**2. Theorem 2: even \(s\) and the graph \(H\) — PROVED**

Consider lines 59–71. Write
\[
N_1(z)=N_{H_1}(z).
\]
After removing the triangle \(\{w,x,y\}\), the detector graph is
\[
H=H_1+\{wx,wy\},
\]
with
\[
B_w=\{x,y\},\qquad
B_x=N_1(x)\cup\{w\},\qquad
B_y=N_1(y)\cup\{w\}.
\]

Since \(xy\notin Q'\), the vertices \(x,y\) are not at distance two in \(H_1\).

The detector–detector conditions hold, including when \(xy\) is an edge of \(H_1\):

- Two unchanged degree-two vertices retain the distinguishing property of the long cycle.
- A degree-three vertex and a degree-two vertex have different neighbourhood sizes after deleting the compared endpoints.
- The degree-three vertices \(x,y\) remain distinguished by their cycle neighbours.
- The only possible new equality involving \(B_w\) would require some cycle vertex to have neighbourhood \(\{x,y\}\), which would put \(xy\) in \(Q'\).

The remaining triangles satisfy all mixed conditions. For an unchanged degree-two detector, its neighbourhood pair lies in \(Q'\). For \(w\), the pair \(xy\) became unused when \(\{w,x,y\}\) was removed. For \(x\):

- a triangle equal to \(B_x\) contains the pair \(N_1(x)\), which lies in \(Q'\);
- a triangle containing \(x\) and both elements of \(N_1(x)\) contains that same unused pair;
- a triangle containing \(x,w\) contains the unused pair \(xw\).

The argument for \(y\) is identical. This also repairs the omission identified in Section 1.

**Degree bookkeeping in line 68 needs clarification.** Its displayed degrees are baseline degrees. The small cycle contributes deficits in the \(\delta=4\) and \(\delta\ge5\) cases; the two points outside the \((s-2)\)-cycle contribute excesses in the \(\delta=3\) case. Carry these contributions through the removal of \(\{w,x,y\}\). The subsequent operations cancel them exactly.

The final number of four-traces is
\[
\delta-2,
\]
as required because \(H\) contributes two more detector incidences than a two-regular graph.

---

**3. Theorem 2: even \(s,\ \delta=4\) — PROVED**

Line 70 gives a valid way to enforce the degree-three restriction on the exceptional four-trace.

Let \(L\) be the vertex set of the five-cycle in the decomposition. Choose the removed triangle \(\{w,x,y\}\) so that
\[
\{x,y\}\cup N_1(x)\cup N_1(y)
\]
is disjoint from \(L\).

Such a choice exists. At most
\[
3|L\setminus\{w\}|\le15
\]
old cycle vertices are forbidden as \(x\) or \(y\). Each forbidden vertex occurs in at most one triangle through \(w\), by pair uniqueness. Before the removal, \(w\) belongs to at least \(d-2\) triangles. Since \(d\ge41\), more than 15 candidates are available.

Now \(H[L]\) is a disjoint union of paths, with \(w\) isolated if \(w\in L\). On at most five vertices, all three-vertex paths in such a graph have a common vertex whenever any exist:

- a five-vertex path has a common middle vertex;
- a four-vertex path has two overlapping three-vertex subpaths;
- otherwise there is at most one component containing a three-vertex path.

Delete a vertex meeting all these paths, and let \(A\) be the remaining four-set.

Then:

1. \(A\) contains no closed detector neighbourhood of a degree-two vertex.
2. \(A\) contains neither \(B_x\) nor \(B_y\), because their two old cycle neighbours lie outside \(L\).
3. \(A\) contains no remaining triangle: every three-subset of a five-cycle contains one of its unused edges.

Adding \(A\), then adding the fifth point to another triangle using the greedy step, supplies exactly the five missing incidences. This produces the required two four-traces.

Thus the repaired degree-three condition is respected by both the exceptional four-set and the later enlargement.

---

**4. Theorem 2: even \(s,\ \delta=3\) — PROVED**

Line 71 needs an existence argument, but its proposed choice works.

Let \(p,p'\) be the two points outside the \((s-2)\)-cycle. An arbitrary BHP decomposition may have
\[
w\in\{p,p'\};
\]
the proof must allow this.

After removing \(\{w,x,y\}\), each of \(p,p'\) still belongs to at least \(d-2\) triangles. Choose a triangle
\[
\{p,a,b\}
\]
whose other two points avoid \(w,p'\). At most two triangles through \(p\) are excluded, so this is possible.

Next choose
\[
\{p',a',b'\}
\]
such that \(a',b'\) avoid \(w,p\) and every vertex at distance at most two in \(H\) from \(a\) or \(b\).

Since \(\Delta(H)\le3\), each closed ball of radius two has at most ten vertices. Thus at most 22 vertices need to be avoided. Each excludes at most one triangle through \(p'\). There are at least
\[
d-2\ge39>22
\]
triangles through \(p'\), so a choice remains. If \(p'\) itself belongs to the forbidden set, it is exempted as the prescribed centre.

Remove the two chosen triangles and add
\[
A=\{a,b,a',b'\}.
\]

This has all required properties:

- \(w\notin A\), including when \(p=w\) or \(p'=w\);
- hence \(B_x,B_y\not\subseteq A\);
- the two residual pairs are at mutual distance at least three, so \(A\) contains no three-vertex path of \(H\);
- every three-subset of \(A\) contains \(ab\) or \(a'b'\), and these pairs occur only in the deleted triangles.

The operation removes exactly one incidence at each of \(p,p'\), preserves all other incidences, and changes two triangles into one four-trace. The final trace count is \(N\).

The excluded case \(c=1\), equivalently \(s=2d\), is correctly retained in Theorem 2.

---

**5. Theorem 2: odd \(s\), decomposition hypotheses, and completion — PROVED**

For odd \(s\), the cycle \(H\) whose distance-two pairs form \(Q\) exists: multiplication by two is invertible modulo \(s\). Its detector neighbourhood pairs are exactly the unused edges of \(Q\).

The cases in lines 49–52 have the correct edge totals. Since
\[
3N=s(d-2)-\delta,\qquad
c=\frac{s-1}{2}-d+2,
\]
we have
\[
3N+cs=\binom{s}{2}-\delta.
\]
The listed changes add exactly \(\delta\) to the total cycle length.

For \(\delta=1\), \(c=1\) would give \(s=2d-1\), but
\[
(d+1)(2d-1)\not\equiv1\pmod3.
\]
Thus \(c\ge2\), as stated.

The exceptional four-set for \(\delta=2\) works by the same path argument as in Section 3. For \(\delta=1\), choose the residual pairs at mutual distance at least three. In a cycle, their two radius-two balls contain at most ten vertices; excluding these and the other prescribed centre leaves a suitable triangle through \(p'\), since its triangle degree is \(d-1\).

For even \(s\), include the \((s-1)\)-cycle \(Q'\) in every decomposition list. The baseline identity is
\[
3(N+1)+(s-1)+(c-1)s
=\frac{s(s-2)}2-(\delta-2).
\]
The modifications in lines 63–66 balance this identity exactly. All multiplicities are nonnegative in the permitted cases, and all lengths lie between three and \(s\), because
\[
0\le\delta\le d,\qquad s\ge2d-1.
\]

The greedy enlargements in line 73 also work. Use the underlying original partial triple system. For a deficit point \(v\), exclude:

- at most \(d\) triangles containing \(v\);
- at most six triangles per existing four-trace;
- at most three triangles whose enlargement would newly contain \(B_u\cup\{u\}\) for a degree-two detector;
- at most four triangles for the degree-three restrictions.

The third bound holds because \(v\) belongs to at most three relevant closed neighbourhoods. The fourth bound is conservative: there are only two degree-three detectors, and each newly forbidden three-subset specifies a pair in the chosen triangle.

There are at most \(d\) four-traces. Therefore \(7d+7\) is a valid upper bound on exclusions. The number of underlying triangles available before enlargement is at least \(N-1\), and
\[
N-1
\ge
\frac{(2d-1)(d-2)-d}{3}-1
>7d+7
\qquad(d\ge41).
\]

An enlarged triangle cannot contain another original triangle: the latter would share a pair with the former. Excluding triangles meeting an earlier four-set in at least two points ensures that the new four-set meets it in at most two points. This also excludes triangles already used for an enlargement.

The outer degree sequence has entries \(d-3,d-4\), even sum, and enough entries for the graphicality criterion used in AMR-2026-077.

For these new cases, connectedness does not require AMR-2026-075: \(H\) itself is connected, and every outside vertex has detector neighbours. The companion note’s Theorem B covers \(s\ge2d+11\), with its connectedness argument confirmed in ANS-696.

Finally, the “at most seven” conclusion is correct. There are six even values
\[
s=2d,2d+2,\ldots,2d+10.
\]
For each, at most one of \(\delta=0,1\) has the required residue modulo three, so at most one \(n\) is excluded. The case \(s=2d,\delta=3\) contributes at most one more.

These are **possible exceptions to the existence proof**, not proved failures of attainment.

---

**6. Theorem 1: weakening the intersection condition — PROVED**

Line 28 is correct. If distinct traces have sizes three or four, the proposed intersections imply:

| Trace sizes | Maximum intersection | Separation obtained |
|---|---:|---|
| \(3,3\) | 1 | Each directional difference is at least 2 |
| \(3,4\) | 2 | The four-set has at least 2 points outside the three-set; symmetric difference at least 3 |
| \(4,4\) | 2 | Each directional difference at least 2; symmetric difference at least 4 |

Thus both DET:IC and ERR:IC retain their outside–outside separation properties.

The detector–outside arguments remain valid because every trace still avoids the original forbidden pairs. Any two points of a detector’s closed neighbourhood are a forbidden pair, so a trace meets that neighbourhood in at most one point. The special-pair arguments also remain valid.

Keeping consecutive ERR:IC rungs
\[
a_0b_0,\ldots,a_{e-1}b_{e-1}
\]
does not invalidate the detector–detector verification. The kept rungs remain disjoint. Two middle-vertex closed neighbourhoods intersect in at most one point; in the other cases the closed neighbourhoods intersect in at most two, with the sizes required by the original proof.

---

**7. Theorem 1: complete certificate enumeration — PROVED**

The finite type enumeration is complete for the conservative forbidden-pair conditions used in the proof.

For DET:IC:

- \(r\in\{0,1,2\}\);
- regular lengths are 18 and 27;
- the first length \(L\) is in \(19,\ldots,27\);
- \(e\in\{0,1,2\}\);
- \(L+e\equiv0\pmod3\);
- the unpaired-middle-vertex flag has two possibilities.

There are therefore
\[
3\cdot2+
3\cdot3\cdot3\cdot2
=60
\]
types.

The actual special-pair pattern can depend on whether the initial middle-vertex group has size six. This does not require another certificate parameter: every special pair joins middle vertices whose positions in the ordered middle-vertex list differ by at most three. The strengthened prohibition in line 31 covers every phase of that grouping.

For ERR:IC:

- \(r\in\{0,1,2\}\);
- the first length \(L\) is in \(16,\ldots,30\);
- \(e\in\{0,\ldots,4\}\);
- \(L+e\equiv0\pmod5\).

These give 45 first-block types. The supplied certificates also include regular lengths 15 and 30, giving six regular types and **51 total**. The proof needs only length 15 for regular ERR blocks; the length-30 certificates are harmless additional coverage.

The congruences ensure that the first block ends at a complete pattern boundary. Later blocks start in the regular pattern. All kept edges and the possible unpaired middle vertex lie in the first block.

For DET:IC, \(s-L=9w\) has \(w\ge3\) in the theorem’s range. Every integer \(w\ge3\) is a nonnegative combination of two and three, giving the required lengths 18 and 27.

**Independent finite verification — NUMERICAL.** My `independent_blocks.py` constructs the complete detector graphs using symbolic vertex names, then computes degrees, distance-two restrictions and special pairs directly. It checks the expected key sets, every triple, pair uniqueness, forbidden pairs, and the exact residual degree vector including the deficiency list.

The completed checks were:

| Kind | Certificate keys | Whole-\(H\) placements | Changed-membership controls rejected |
|---|---:|---:|---:|
| DET:IC | 60 | 1,512 | 60 |
| ERR:IC | 51 | 2,520 | 51 |
| Total | 111 | 4,032 | 111 |

The contexts include first, interior and final blocks, and both DET special-pair grouping phases. All passed.

The finite checks certify the listed blocks. The pattern argument above explains why they cover arbitrary permitted \(s\).

---

**8. Theorem 1: parameters, deficiencies and enlargements — PROVED**

With
\[
t=\left\lfloor\frac{d-3}{3}\right\rfloor,\qquad
r=d-3-3t,
\]
the parameters satisfy
\[
d_0=3(2D-1)+3,\qquad C=2D-5.
\]
Consequently
\[
t\ge2D-1,\qquad
2(D+3t)=2d+2D-6-2r<s.
\]

This gives exactly
\[
(D,d_0,C)=(27,162,49),\qquad(30,180,55).
\]

Let \(\rho\le2\) be the first-block deficiency. Regular-block degree sums are divisible by three, so
\[
\rho\equiv X\pmod3.
\]
Since \(X\ge0\) and \(0\le\rho\le2\), this implies \(\rho\le X\).

Delete
\[
k=\frac{X-\rho}{3}
\]
long triangles, choosing them outside the two connectivity orbits if desired. There are \((t-2)s\) eligible long triangles, whereas \(k\le(d+3)/3\). The total deficiency is now \(X\).

For each missing incidence at \(v\), the exclusions in line 33 are valid:

- at most \(d\) triangles contain \(v\);
- at most \(7d\) contain a forbidden partner of \(v\);
- at most six per earlier four-trace share two points with it.

Here the seven-partner bound concerns the original forbidden pairs, not the additional conservative restrictions used only to find the block certificates.

Thus at most
\[
8d+6(d+3)=14d+18
\]
triangles are excluded. Even restricting candidates to the surviving long triangles leaves at least
\[
ts-k>14d+18
\]
candidates throughout the claimed range.

The final trace count and degrees are exact. The graphicality and parity argument of AMR-2026-077 applies to the outer degrees \(d-4,\ldots,d-2\). Enlargements retain all original memberships, so the preserved long-distance connectivity argument remains valid.

Therefore Theorem 1, including connectedness and the constants \(49,55\), is proved.

---

**9. Simpson and BHP — ADEQUATE**

I checked Simpson’s original Theorems 1 and 2 in the publisher’s accessible article text. The perfect-sequence conditions are
\[
t\ge2D-1,
\]
with \(t\equiv0,1\pmod4\) for odd \(D\), and \(t\equiv0,3\pmod4\) for even \(D\). The hooked conditions are
\[
t(t-2D+1)+2\ge0,
\]
with the complementary residue classes. Thus every \(t\ge2D-1\) used here is covered. The companion theorem uses \(D=7,t\ge13\), also within these hypotheses. [Simpson, *Langford sequences: perfect and hooked*](https://www.sciencedirect.com/science/article/pii/0012365X83900080)

For BHP, I read Theorem 1 in both the 43-page version bearing the published title and the expanded version. It gives precisely the decomposition statement used here: the cycle lengths must lie between three and the order, and their sum must equal the edge count of the complete graph, or of the complete graph minus a perfect matching. There are no additional hypotheses. [BHP, Theorem 1, arXiv version 3](https://arxiv.org/pdf/1204.3709v3), [expanded version](https://arxiv.org/pdf/1204.3709)

The published title, authors, journal, pages and abstract agree with the note. The correct DOI is **10.1112/plms/pdt051**. I did not retrieve the journal PDF itself; the publisher’s abstract agrees with the theorem text inspected in the arXiv versions. [Published record](https://academic.oup.com/plms/article/108/5/1153/1519667)

The construction does not demand prescribed intersections between BHP’s cycles. The additional triangle selections were justified above for an arbitrary resulting decomposition. This distinction is essential: BHP alone would not justify prescribing those intersections.

---

**10. Programs, coverage and failure status**

**Successful suite — ADEQUATE.** I ran the unmodified `run_checks.sh` from a scratch copy. It returned zero and reproduced the frozen output exactly.

Its successful scope was:

- all 111 block certificates, with all 111 submitted negative controls rejected;
- 60 IC constructions at each of eight kind/degree combinations, totaling **480**;
- all **229** invoked ERR:LD cases.

The IC degrees were
\[
162,163,164,174
\]
for DET:IC and
\[
180,181,182,192
\]
for ERR:IC.

**Independent ERR checks — NUMERICAL.** My checker independently verified all 229 constructed witnesses for
\[
8\le d\le20,\qquad 2d-1\le s\le2d+3,
\]
with the runner’s admissibility conditions and exclusions. It checked detector degrees, closed domination, every defining vertex-pair condition, and Erdős–Gallai for the outer degree sequence. All passed.

I also checked the detector and initial-triangle arguments for all 78 permitted attachments \(w0,wy\) on a fixed \(C_{81}\).

**Coverage description — ADEQUATE, with precise interpretation.**

- The programs do **not** construct the outer edges. The IC checker verifies sufficient degree-sequence conditions; my ERR checker independently applies Erdős–Gallai. These establish existence of the outer graph without explicitly building it.
- The IC runs use BBG sequences only for
  \[
  t\equiv2D-1\pmod4.
  \]
  They do not test all Simpson residue classes or hooked constructions.
- The IC targets are 60 sampled admissible values of \(n\) per invoked degree, not an exhaustive interval.
- The ERR constructor finds a triangle packing by hill climbing. It does not implement BHP or construct the full cycle decomposition.

Lines 81–82 disclose these limitations honestly. The mathematical coverage of untested Langford classes comes from Simpson’s theorem and the general difference-triple proof.

I did not independently measure the claimed 33-second runtime or 0.06-GB peak memory.

**Failure exits.**

The full runner is **ADEQUATE**. Its error markers and output checks propagate failures to a nonzero final status. With Python deliberately made to return 23, the unmodified runner returned **1** and did not print success.

The standalone drivers **NEED FIX if intended as automated pass/fail tests**:

- `verify_blocks.py` can print fewer successful certificates without explicitly returning failure;
- `ic.py:88–91` prints check results without explicitly exiting nonzero for a failed construction;
- `errbhp.py:88–90` prints missing constructions without explicitly exiting nonzero.

The runner’s expected-output checks catch these reported failures in the submitted suite.

An attempted additional test that would corrupt a copied certificate was blocked because the copied frozen JSON retained read-only permissions. I stopped that test without changing permissions. No conclusion above relies on that uncompleted test.

The independent programs and records are:
```text
independent_blocks.py
independent_blocks.log
independent_err.py
independent_err.log
submitted_run.log
failure_status.py
failure_status.log
failure_runner.log
```

---

**11. Required edits and literature scope**

Before treating the frozen note as publication-ready:

1. **Line 43:** add the forbidden three-trace \(A=B_x\), and explain its exclusion by \(Q'\).
2. **Line 68:** describe the stated degrees as baseline degrees, retaining the small-cycle deficits or omitted-point excesses.
3. **Lines 70–71:** include the selection counts: at most 15 rejected triangles for \(\delta=4\), and the bounded-neighbourhood exclusion argument for \(\delta=3\).
4. **Line 71:** explicitly allow \(w\in\{p,p'\}\).
5. **Line 73:** explain that the greedy count uses underlying original triangles, including those already enlarged.
6. **Programs:** distinguish the runner’s nonzero failure status from the standalone drivers’ printed reporting.

The literature checks were performed on **2026-12-25 JST**, targeting the exact Simpson and BHP statements and BHP’s publication details. No MathOverflow page or Stack Exchange API was used. These checks establish the cited inputs, not priority for the new threshold results. Retaining “novelty is not claimed” is appropriate.

With the corrections and arguments above, **both theorem statements are supported**. The excluded ERR:LD cases remain unresolved by this construction.
