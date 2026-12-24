# Referee report: exact minimum sizes of fault-tolerant identifying codes

All line references below refer to the submitted `NOTE.md`.

**Overall verdict:** Theorem 1(a), the gluing lemma, and Theorems 2–3 are **PROVED**, with the finite certificates verified as described below. The submitted proof of Theorem 1(b) has a **GAP** in Lemma 2: the claimed strict decrease of bad memberships is not justified when repeated entries are allowed. A complete repair is given below, establishing Theorem 1(b).

| Requested item | Verdict |
|---|---|
| Section 2: gap identities and exceptional gaps | **PROVED** |
| Section 3: gluing lemma | **PROVED** |
| Section 4: Lemma 2 | **GAP as written; repaired below** |
| Section 4: RED connectivity | **PROVED** |
| Theorems 2–3: finite verification and coverage | **PROVED using verified finite certificates** |
| Comparison with Jean–Seo’s Table 2 | **PROVED consistent with Theorem 2** |

## 1. Gap identities and lower bounds — PROVED

The identities in lines 36–42 are correct, including their use for graphs of maximum degree at most \(\Delta\).

Write
\[
D=\sum_{u\in S}(\Delta-\deg_Gu).
\]
Double counting gives
\[
\sum_v x_v=(\Delta+1)s-D.
\]

### RED

Since every vertex has \(x_v\ge2\),
\[
\sum_vx_v
 =2n+X+\sum_{u\in S}(\deg_Hu-1)
 =2n+X+2|E(H)|-s.
\]
Consequently,
\[
(2\Delta+1)s-4n
 =2D+2X+4|E(H)|-3s
 =2D+2X+\sum_C(4e_C-3t_C).
\]

Every component of \(H\) has at least four vertices. Indeed, components on one, two, or three vertices violate either domination or RED separation. Writing
\[
e_C=t_C-1+j_C,\qquad j_C\ge0,
\]
gives
\[
4e_C-3t_C=t_C-4+4j_C\ge0.
\]

Thus the RED identity and its nonnegativity assertion in lines 36 and 44 are **PROVED**.

### DET

Two vertices with signatures of size two must have disjoint signatures. Hence
\[
2n_2\le s.
\]
Adjacent detectors cannot both have degree at most two in \(H\), because their signatures would share both endpoints and neither directed difference could reach two. Thus low detectors are adjacent only to high detectors.

Two leaves cannot have the same high neighbour, so \(a\le h\). Counting high–low incidences gives
\[
a+2b=K-2e,\qquad
2s=2h+a+K-2e.
\]
Also,
\[
\sum_vx_v=3n-n_2+(K-2h)+X.
\]
Therefore
\[
\delta=s+6D-6n_2+6K-12h+6X.
\]
Using the displayed expression for \(2s\), this becomes exactly
\[
\boxed{\delta
 =6D+3(s-2n_2)+5(K-3h)+(h-a)+2e+6X.}
\]
Every summand is a nonnegative integer.

Thus lines 37 and 41 are **PROVED**. In particular, \(n_2\) correctly counts all vertices with \(x=2\), including detector leaves.

### ERR

Here every detector has degree at least two in \(H\). Two degree-two detectors cannot be adjacent: their signatures would each have size three and would share both endpoints, giving symmetric difference at most two.

Consequently,
\[
2b=K-2e,\qquad 2s=2h+K-2e,
\]
and
\[
\sum_vx_v=3n+(K-2h)+X.
\]
Substitution yields
\[
\boxed{\delta=5D+4(K-3h)+2e+5X.}
\]
All terms are nonnegative integers.

Thus lines 38 and 42 are **PROVED**.

### Exceptional gaps

The exclusions in lines 47–50 are correct.

- **DET, \(\delta=1\).** Since
  \[
  \delta\equiv s\pmod2,
  \]
  \(s\) is odd. Thus \(s-2n_2\ge1\), and its contribution alone is at least three.

- **ERR, \(\delta=1\) or \(3\).** Neither value can be expressed using the nonnegative terms with coefficients \(5,4,2,5\).

- **RED, odd \(\Delta\), \(\delta=1\).** Necessarily \(D=X=0\). There is exactly one component of contribution one, which must be a five-vertex tree; all other components have four vertices. Hence \(s\equiv1\pmod4\). But
  \[
  \delta\equiv(2\Delta+1)s\equiv3\pmod4,
  \]
  a contradiction.

- **RED, \(\Delta=3\), \(\delta=3\).** A five-vertex tree of maximum degree three always has a leaf adjacent to a degree-two vertex. Their signatures are \(\{\ell,c\}\) and \(\{\ell,c,y\}\), violating RED separation. Thus no component can contribute one.

  If \(D+X=1\), the remaining component contribution would be one, which is impossible. Therefore \(D=X=0\). The total contribution three must then come from one seven-vertex tree, with all other components having four vertices. Hence \(s\equiv3\pmod4\), whereas
  \[
  \delta\equiv7s\equiv1\pmod4,
  \]
  again a contradiction.

These arguments establish Theorem 1(a).

For the maximum-degree extension, the ERR exclusions \(\delta=1,3\) apply for every \(\Delta\). The observation that odd \(d\) makes these gaps impossible by parity uses regularity and \(nd\) even; it should not be used to discard these exclusions for arbitrary graphs of odd maximum degree.

## 2. Gluing lemma — PROVED

Lemma 1, lines 56–57, is correct.

Let \(A_v=N_S[v]\). Only \(A_{x_1}\) and \(A_{x_2}\) change:
\[
A'_{x_1}=(A_{x_1}\setminus\{y_1\})\cup\{y_2\},\qquad
A'_{x_2}=(A_{x_2}\setminus\{y_2\})\cup\{y_1\}.
\]
Their cardinalities remain unchanged.

For a changed signature and an unchanged signature in its original graph, intersection size cannot increase. Separation therefore cannot deteriorate.

For a changed signature and an unchanged signature in the other graph, their intersection has size at most one. This gives:

- RED: symmetric difference at least \(2+2-2=2\);
- DET: the changed signature has size at least three, so its directed difference has size at least \(3-1=2\);
- ERR: symmetric difference at least \(3+3-2=4\).

The two changed signatures are disjoint, so their mutual separation is also sufficient.

The new graph is simple and \(d\)-regular. Because \(G_2-x_2y_2\) is connected, both possible components of \(G_1-x_1y_1\) connect to it through the new edges. Hence the result is connected.

The iteration argument in line 59 is also correct. The edge \(x_1y_2\) remains an admissible first-side port; the first-side port need not be a nonbridge.

If the block has \(N\) vertices, \(b\) detectors, and \(qb=pN\), then
\[
s_0(n+N)=s_0(n)+b,\qquad
\delta_0(n+N)=\delta_0(n).
\]
The exception indicator is consequently unchanged, giving
\[
F(d,n+N)=F(d,n)+b.
\]

## 3. Lemma 2 — GAP in the submitted proof, with a complete repair

### The defective step

Line 77 asserts, in translation:

> “Both new memberships are good … so the number of bad memberships decreases.”

This assertion needs an additional argument when repeated entries are allowed.

Consider two rows
\[
A=\{x,x\},\qquad B=\{z,z\},
\]
where \(x,z\) are sufficiently far apart in \(\Gamma\). Swapping one occurrence produces
\[
A'=\{x,z\},\qquad B'=\{x,z\}.
\]
The two rows now repeat the same pair. Both new memberships remain bad, and the four affected memberships remain bad.

This situation respects the construction’s actual capacities. For example, take RED with \(d=3\), let \(H\) consist of four claws, and assign one double-entry row \(\{u,u\}\) to each leaf \(u\). Then
\[
s=16,\qquad n=28,\qquad \delta=0.
\]
Each leaf has its prescribed multiplicity two. Choosing leaves in different claws satisfies the distance requirement. The swap leaves the number of bad memberships equal to 24.

The program `switch_counterexample.py` reproduces this example and also verifies a valid connected equality construction with the same capacities.

This example refutes the stated local strict-decrease assertion. It does **not** refute Lemma 2: the example is not asserted to minimize bad memberships globally. The missing step is a justification that repeated entries can first be excluded.

### Replacement proof

Apply the placement argument to the **free rows**. In DET, first reserve the prescribed pairs of middle detectors, subtract their incidences from the capacities, and forbid these pairs in the free rows.

Let:

- \(L\le4\) bound row size;
- \(g(u)\le d\) be each detector’s remaining multiplicity;
- \(T=\sum_u g(u)\) be the total number of free memberships.

Join distinct detectors in \(\Gamma\) when they form a forbidden pair or occur together in a current row.

The forbidden-pair graph has degree at most
\[
d(d+1)+1.
\]
The first term bounds co-occurrence in detector signatures; the extra one allows a reserved DET partner. Current rows add at most \(d(L-1)\le3d\) neighbours. Thus
\[
\deg_\Gamma(u)\le B:=d^2+4d+1.
\]

For any row \(A\), at most
\[
L(1+B^2)
\]
detectors lie at distance at most two from some element of \(A\). They account for at most
\[
Ld(1+B^2)
\]
memberships. Hence, once
\[
T>Ld(1+B^2),
\]
there is a membership \((B,z)\) whose detector \(z\) has distance at least three from every detector occurring in \(A\).

Now use two successive minimizations.

**First remove repeated entries within rows.** Minimize
\[
C=\sum_A\sum_u\binom{m_A(u)}2,
\]
where \(m_A(u)\) is the multiplicity of \(u\) in row \(A\).

If \(A\) repeats \(x\), choose a far membership \((B,z)\) and swap one \(x\) with one \(z\). The distance condition implies that \(z\) is absent from \(A\) and \(x\) is absent from \(B\). Therefore
\[
C_{\mathrm{new}}-C_{\mathrm{old}}
 =-(m_A(x)-1)-(m_B(z)-1)<0,
\]
a contradiction. Thus the minimum has no repeated entries.

**Then remove bad memberships.** Among allocations with no repeated entries, minimize the number of bad memberships. If \((A,x)\) is bad, choose a far membership \((B,z)\) and perform the same swap.

The swap preserves the absence of repeated entries. Every new pair is permitted and was absent before the swap, by the distance condition. The two changed rows cannot create the same new pair with each other: that would require \(x\) to remain in \(A\) and \(z\) to remain in \(B\), which simplicity of the rows excludes.

Thus the two new memberships are good, no other membership becomes bad, and at least the selected bad membership disappears. This contradicts minimality.

The resulting allocation satisfies the required conditions.

Finally, \(T\to\infty\) for each fixed \(d\):

- RED: \(T=(d-2)s+2c(H)\ge s\);
- DET: the \(h\) leaves alone supply at least \(2h\) free memberships;
- ERR: the \(\frac32h-e\) middle detectors each supply at least one free membership.

Here \(e\) is bounded while \(h\to\infty\). This proves Lemma 2 for sufficiently large \(s\).

**Required revision:** replace line 77 with this two-stage argument, and specify in line 76 that the reserved DET pairs are excluded from the rows being freely allocated.

## 4. Remaining steps of Theorem 1(b)

### Detector graph and arithmetic — PROVED

The choices in lines 68–70 have the stated sizes and gaps.

For DET, put
\[
b=h-e,\qquad \varepsilon=b\bmod2=s\bmod2.
\]
There are \(h\) leaves and \(\lfloor b/2\rfloor\) non-detector pairs, so
\[
n_2=h+\lfloor b/2\rfloor,\qquad
s-2n_2=\varepsilon.
\]
Consequently, the gap is exactly
\[
\delta=3\varepsilon+2e,
\]
as required.

For ERR,
\[
s=\frac52h-e,\qquad \delta=2e+5X.
\]
The congruence in line 70 makes \(h\) an even integer. When \(X=1\), one has \(d\ge4\), so the exceptional four-element non-detector signature is permitted.

For RED, the stated component sizes have contributions \(0,1,2,3\), respectively, and the congruences in line 68 ensure that the remaining vertices can be filled with claws. For fixed \(d\), the exceptional part has bounded size.

The detector-signature checks in line 72 are correct for sufficiently large base graphs and the stated separated choices of retained edges and middle pairs.

### Degree completion — PROVED, with a detail to add

Line 81 says:

> “The degree sequence is bounded and has many vertices, so it can be realized as a simple graph.”

This is valid here, but “many vertices” should explicitly refer to positive residual degrees.

The residual degree sum is
\[
dn-2ds+2|E(H)|,
\]
which is even. Except for cubic ERR, the number of positive residual degrees tends to infinity:

- RED has many signatures of size two;
- DET has many reserved signatures of size two;
- ERR with \(d\ge4\) has many signatures of size three.

For cubic ERR all residual degrees are zero.

An elementary Erdős–Gallai argument completes the justification. If an even degree sequence has \(t\) positive entries, all at most \(R\), then \(t\ge R(R+1)\) suffices. For \(k\le R\), the right side of the Erdős–Gallai inequality is at least
\[
t-k\ge R^2\ge kR.
\]
For \(k\ge R+1\), its term \(k(k-1)\) alone is at least \(kR\).

Thus the required simple graph on the non-detectors exists for all sufficiently large \(n\).

### RED connectivity — PROVED

The argument in line 83 is correct, with the following explanation of the nonbridge.

Contract each tree component of \(H\), retaining only detector–non-detector edges. Every non-detector has degree at least two in this quotient multigraph. Every contracted tree has degree at least
\[
3(d-1)\ge6,
\]
because it has at least three leaves.

Hence the finite quotient multigraph contains a cycle; parallel edges may constitute a two-edge cycle. A quotient cycle lifts through the connected detector trees to show that its incidence edges are not bridges in the original graph.

Choose such a nonbridge port in one connected component and any port in another. Lemma 1 joins the components while preserving regularity, the code, \(H\), and signature sizes. This contradicts minimality of the number of components.

DET and ERR are connected immediately from connectedness of \(H\) and domination.

**Conclusion:** with the repaired Lemma 2, Theorem 1(b) is **PROVED**.

## 5. Theorems 2–3 and the finite checks — PROVED

These theorems do depend on finite verification. The dependence is adequate: the supplied graphs are certificates of existence, while the universal lower bounds and gluing lemma supply the mathematical reduction.

I verified all 20 entries in the submitted checksum manifest. The copied sources, data, and runner matched their submitted originals.

### Independent certificate verification

The independent program `independent_verify.py` imports no author checking functions. It reconstructs adjacency sets and verifies:

- simplicity, regularity, and connectedness;
- the literal domination and separation conditions;
- the stated detector count \(F_K(d,n)\);
- every residue class required by the theorem;
- equality and a nonbridge port in each block;
- two successive gluings for every required starting class.

It verified all **289 stored graphs** and **344 gluing operations**.

The finite coverage is:

| \(d\) | Kind | Block size \(N\) | Complete seed interval | Additional requirement |
|---:|---|---:|---|---|
| 3 | RED | 14 | \(8,10,\ldots,20\) | None |
| 3 | DET | 50 | \(10,12,\ldots,58\) | Use \(60\) as the repeatable seed for the class of \(10\) |
| 3 | ERR | 12 | \(8,10,\ldots,18\) | None |
| 4 | RED | 18 | \(11,\ldots,28\) | None |
| 4 | DET | 31 | \(11,\ldots,41\) | None |
| 4 | ERR | 23 | \(13,\ldots,35\) | Direct certificates at \(10,11\) |
| 5 | RED | 22 | \(14,16,\ldots,34\) | None |
| 5 | DET | 74 | \(20,22,\ldots,92\) | None |
| 5 | ERR | 28 | \(16,18,\ldots,42\) | Direct certificate at \(12\) |

The special DET treatment at \(n=10\), described in line 61, is sufficient. The certificate at \(10\) proves that isolated value, and the certificate at \(60\) starts the infinite progression \(60,110,160,\ldots\).

Thus the intervals and extra certificates prove exactly the ranges claimed in Theorems 2–3.

### Exhaustive small cubic cases

I independently enumerated cubic graphs after fixing \(N(0)=\{1,2,3\}\), which loses no isomorphism class, and searched detector subsets directly.

| \(n\) | Normalized labelled graphs examined | RED minimum | DET minimum | ERR minimum |
|---:|---:|---:|---:|---:|
| 4 | 1 | No code | No code | No code |
| 6 | 7 | 6 | No code | No code |
| 8 | 553 | 6 | 7 | 7 |

Disconnected graphs were included. These results establish the exceptional small cases used in Theorem 2.

For completeness, line 23 should explicitly mention that \(n=4\) has no RED code either: the only cubic graph is \(K_4\), whose vertices have identical closed neighbourhoods.

### Supplied test suite

The supplied suite also completed with exit status zero and printed `ALL CHECKS PASSED`.

Its numerical results included:

- gap identities on 2,597 RED, 857 DET, and 817 ERR instances generated from 3,000 random graph trials;
- all 289 stored certificates and the required gluings;
- 252 successful large-\(n\) construction instances for \(d=3,4,5\), over the ranges selected by the runner.

The random identity checks and construction samples are supporting numerical evidence. They are not substitutes for the proofs above.

Two limitations of the checking code should be distinguished from defects in the results:

1. The detector-removal control in `src/check.py`, lines 47–48, removes only detector \(0\). Its failure is not an exhaustive minimality check. Minimality follows from the proved lower bounds.
2. `src/small.py`, lines 19–31, prints its results without asserting the expected answers. I independently reproduced and asserted those answers.

The unsuccessful annealing searches in line 29 prove no nonexistence. The note correctly leaves those small \(d=4,5\) cases unresolved, and Theorem 3 does not claim them.

**Execution limitation:** the environment refused the requested `nice` priority adjustment. The launched wrapper nevertheless executed the suite and returned zero; no alternative priority-setting method was attempted.

## 6. Jean–Seo’s Table 2 — consistent

Jean–Seo’s Table 2 reports the following minima over connected cubic graphs. The table was checked directly in the paper, rather than accepted from the hardcoded transcription in `src/small.py`. [Jean–Seo, Table 2](https://arxiv.org/pdf/2112.01685)

| \(n\) | Table 2 | Theorem 2 |
|---:|---:|---:|
| 6 | 6 | 6 |
| 8 | 6 | 6 |
| 10 | 6 | 6 |
| 12 | 8 | 8 |
| 14 | 8 | 8 |
| 16 | 10 | 10 |
| 18 | 11 | 11 |
| 20 | 12 | 12 |

There is **no discrepancy with Theorem 2**.

The “difference only at \(n=6\)” reported in line 89 and by `src/small.py` concerns the general expression \(F_{\mathrm{RED}}(3,n)\), which gives \(4\) at \(n=6\). Theorem 2 explicitly replaces that value by \(6\), making the theorem agree with every entry of Table 2.

The source comparison was performed on 2026-12-24. This review verifies the stated comparison and mathematical claims; it does not certify the completeness of the novelty search in Section 6.

## Required revision

The substantive correction is to **replace the single bad-membership minimization in line 77 by the two-stage minimization proved above**. Also clarify that the DET reserved pairs are fixed before free placement, expand the positive-residual-degree justification in line 81, and explicitly state the absence of cubic RED codes at \(n=4\).

With those revisions, all three theorems have complete arguments, with Theorems 2–3 supported by the verified finite certificates.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a working note in Japanese, `NOTE.md`, and the files that came with it. The note is not included, and the line numbers refer to it. Lemma 1 of the note is Lemma 5 of [AMR-2026-058](../papers/fault-tolerant-identifying-codes-orders/paper.md), Lemma 2 is Lemma 6, and the gap identities are Lemma 4. The published text uses the repair of Lemma 2 given here and contains the clarifications that the report asks for. Version 2 of the paper has further results, which this report does not cover; see [ANS-603](ANS-603-codex-codes-small.md), [ANS-606](ANS-606-codex-codes-red.md) and [ANS-614](ANS-614-codex-058v2-confirm.md). After the report, `small.py` was changed so that it checks its results against the expected ones, and the names of folders and references in the programs were adapted. The programs of the review are not included. In this copy the word “frozen” was replaced by “submitted”; nothing else was changed. SHA-256 of the original report: `73040ce976fa7f2b6b00706c792a6beabfd8b86f2685aa50155b864c038c032f`.
