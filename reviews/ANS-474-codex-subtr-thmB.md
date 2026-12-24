**REQ-474 — Referee report**

**Verdict: Theorem B is PROVED, using the previously accepted Theorem A and the repairs below.** The frozen formulas for \((\ell,p)\) survive all checks performed here.

There is a repairable **GAP** in the presentation of window minimality: the implementation establishes enough to prove minimality, but some saved markers are **WRONG as certificates valid for all larger \(q\)**. The unrestricted lattice-feasibility routine also needs justification or replacement. Neither issue changes the resulting formulas. Two prose summaries require correction.

All line references refer to the submitted files, except where another folder is explicitly named.

| Step | Verdict | Finding |
|---|---|---|
| Uniform `Qbound`, `provefam.py:18–30` | **PROVED** | The vertex and recession-direction bound is valid; the stabilization argument is supplied below. |
| Symbolic mex verification, `param.py:103–149` | **PROVED on the frozen certificates, after the lattice audit below** | All 166 parts were replayed successfully with exact integer feasibility. |
| Window minimality, `provefam.py:124–144` | **GAP, repaired below** | Different \(q\) may use different unique windows. The saved first window need not remain unique. |
| Constant-period minimality, `provefam.py:147–158` | **PROVED** | Rotation symmetry of the maximal cyclic runs determines the primitive period. |
| Preperiod minimality, `provefam.py:164–167` | **PROVED** | The final-letter mismatch rules out an earlier periodic onset. |
| Coverage, `coversym.py:13–37` | **PROVED on the frozen regions** | Exact adjacency identities and nondecreasing interval widths justify extension to all \(a\). |
| Small \(a\), including the 270 additional classes | **PROVED using Theorem A and the replay below** | The additional keys and certificates are complete. |
| Period summary for \(k=2\), `NOTE2.md:30` | **WRONG as written** | It omits necessary conditions on \(j\). |
| Unqualified preperiod conversion, `NOTE2.md:95` | **WRONG as written** | The relation \(q_G=q_P+1\) applies to Phase I, not the pure phases. |
| Comparison with the specified Zenodo document | **Partially verified; source-access GAP** | An indexed abstract supplied matching formulas, but the DOI document itself was unavailable. |

**Uniformity in \(q\).** Fix an integer lattice point \((a,s)\) in a recorded region and put \(h=(k+1)a\). Every coarse endpoint used by `Qbound` has the form
\[
A hq+K(a,s).
\]
These endpoints include literal-run boundaries, repeated-segment boundaries, and their translates by \(0,a,ka,c\).

For two endpoints with \(A_1<A_2\), their separation is at least \(h\) when
\[
q\ge
\frac{h+K_1(a,s)-K_2(a,s)}
     {(A_2-A_1)h}.
\]
This is exactly the inequality bounded in `provefam.py:27–29`.

For a numerator \(Ba+Cs+D\), make the change of variables
\[
t=\frac1a,\qquad v=\frac{s}{a}.
\]
The quotient becomes
\[
\frac{B+Cv+Dt}{k+1}.
\]
It is affine on the transformed region. For the frozen unbounded bands, its maximum is bounded by its values at the finite vertices and at the limiting endpoints \(t=0\), corresponding to the two recession directions. Thus the rational calculation followed by `ceil` supplies a uniform integer bound.

Here is the remaining stabilization argument needed for `NOTE2.md:44`.

For fixed \((a,s)\), endpoints having equal \(A\) retain their separations and ordering. Endpoints having different \(A\) are separated by at least \(h\) from \(Q_0\) onward. Between consecutive coarse cuts, the candidate word and every legal predecessor word are either constant or \(h\)-periodic. Their phases are independent of \(q\), since changing an endpoint or the move \(c\) changes its \(q\)-dependent contribution by an integer multiple of \(h\).

Consequently:

- A cut interval of fixed width retains the same local mex configurations.
- An interval whose width grows already contains every residue modulo \(h\) at \(Q_0\).

The mex verification at \(Q_0\) therefore covers every later \(q\). The explicit checks cover \(q_{\min}\le q\le Q_0\).

The additional structural requirements hold on the frozen templates: repeated blocks have length \(h\), their repetition-count slopes are nonnegative, and every constituent run has positive length throughout its region. The test of \(|V_q|\ge c\) at \(q_{\min}\), together with its nonnegative excess slope, extends that inequality to every later \(q\).

Finally, verifying \(U_qV_qV_q\) proves \(U_qV_q^\infty\). Indeed, with \(L=|U_q|\) and \(P=|V_q|\ge c\), the verified interval contains
\[
[L+c,L+c+P).
\]
Every predecessor there lies in the periodic portion. Translating these recurrence equations by multiples of \(P\) proves the entire tail.

**Window minimality: the saved marker needs repair.** The relevant lines are
```python
cand=found if cand is None else cand
```
at `provefam.py:141`, followed by `return cand` at line 143.

The function finds a unique width-\(w\) window separately at every tested \(q\), but retains the window from the first \(q\). It never checks that this retained window remains unique.

A concrete example is `fam_k2.jsonl:1`. Its saved marker is
\[
((0,(1,-1,0)),),
\]
a maximal zero-run of length \(a-s\). At \(a=3,s=1\), it occurs once when \(q=1\), but twice when \(q=2\). At \(q=Q_0+10=12\), it occurs twelve times. Across all four files, **23 saved markers fail uniqueness at \(Q_0+10\)**.

This does not invalidate the calculated periods. The sufficient argument is:

1. For each tested \(q\le q_*:=Q_0+10\), some width-\(w\) window is unique.
2. Use the unique window found at \(q_*\) for the extension beyond \(q_*\).
3. Every growing repeated segment contains at least \(w+2\) copies at \(q_*\), and every repeated block is nonconstant.

The third property holds for all 94 parts with period linear in \(c\).

To justify the extension, consider maximal runs in the cyclic word. A width-\(w\) window lying wholly within a repeated block’s periodic interior has at least two translated occurrences once there are \(w+2\) copies. It therefore cannot be unique. A unique window must involve a segment boundary. Its bounded neighborhood is unchanged when additional block copies are inserted, because the two ends of each repeated segment are already separated by more than the window can span. Insertion only increases multiplicities of interior windows. Boundary-window uniqueness is preserved.

A unique maximal-run window rules out every nontrivial rotational symmetry of the word. Hence its primitive period is \(|V_q|\).

The concrete correction is to return the final `found` at line 143, rather than the first `cand`, and revise the docstring to distinguish the separate finite-\(q\) witnesses from the final witness used for extension. This changes the saved evidence, not acceptance or any \((\ell,p)\) formula. The completed replay of `minimality2` already establishes existence of the final witness in every relevant part.

**Constant periods and preperiods.** For a nonconstant cyclic word, every period maps maximal-run boundaries to maximal-run boundaries. Thus its primitive period is obtained from the least rotation preserving both run letters and run lengths. This proves the procedure in `provefam.py:150–156`.

The recovered constant periods equal \(h/d\) with \(1\le d\le5\), throughout their respective regions. Their integer-valued run-length expressions ensure that \(d\mid h\) at every applicable lattice point.

When \(U\ne\varnothing\), the last-segment check ensures that its nominal final letter exists. The verified mismatch is
\[
g(L-1)\ne g(L-1+p).
\]
Any eventual period is a multiple of the primitive tail period \(p\). An earlier periodic onset would therefore force equality with the same tail phase, contradicting this mismatch. Hence \(L=\ell\).

**Integer parameters and real regions.** Proving affine inequalities on an entire real region is a valid sufficient condition for its integer points. It can reject a valid lattice-only certificate, but cannot create a false positive.

The split operation uses
\[
F\le-1,\qquad F=0,\qquad F\ge1.
\]
These cases cover all relevant lattice points because the compared endpoint forms have integer coefficients. They need not cover every real parameter point.

The problematic general-purpose step is `param.py:91–98`, which describes `_has_int` as trying a few values of \(a\), and tests only through `alo+60` on an unbounded region. This is not a general feasibility proof. For example,
\[
a\ge1,\qquad 1\le s\le a/100
\]
first contains an integer point at \(a=100\), which the routine misses.

I replayed all frozen family certificates after replacing this test with exact feasibility. Let
\[
D=\operatorname{lcm}(\operatorname{den}(l_1),\operatorname{den}(l_2)).
\]
For each residue class of \(a\) modulo \(D\), the integer width
\[
\lfloor l_2a+m_2\rfloor-\lceil l_1a+m_1\rceil
\]
is an affine function of the progression index. Existence of a nonnegative value is then decided exactly, including any finite upper bound on \(a\).

All certificates passed. Across **220 feasibility calls**, the exact test and the original test made the same decisions. Thus the sampling defect did not affect these frozen certificates.

**Coverage for every \(a\ge A_0\).** A precise extension argument supplements `NOTE2.md:58–59`.

Write the integer endpoints of interval \(i\) as
\[
L_i(a)=\lceil\lambda_i a+\mu_i\rceil,\qquad
H_i(a)=\lfloor\rho_i a+\nu_i\rfloor.
\]
Choose the reported common denominator \(D\). Then
\[
L_i(a+D)=L_i(a)+D\lambda_i,\qquad
H_i(a+D)=H_i(a)+D\rho_i.
\]
The checked condition \(\rho_i=\lambda_{i+1}\) makes each adjacency defect
\[
L_{i+1}(a)-H_i(a)-1
\]
periodic modulo \(D\).

For the frozen regions I additionally checked:

- The order from `coversym` agrees with exact lexicographic ordering by lower-bound slope and intercept.
- Every region has \(\lambda_i\le\rho_i\).
- The raw adjacency identities hold throughout the tested two periods, before removing empty regions.
- Every interval has \(H_i(a)\ge L_i(a)-1\).

Along each residue class modulo \(D\), interval widths are nondecreasing. Thus the endpoint conditions, adjacency identities, and nonnegative cardinalities extend indefinitely. Empty intervals with \(H_i=L_i-1\) consume no lattice points and cause no gap. This also handles nonintegral points on special lines.

The results are:

| \(k\) | \(A_0\) | \(D\) |
|---:|---:|---:|
| 2 | 3 | 2 |
| 4 | 5 | 6 |
| 6 | 8 | 12 |
| 8 | 10 | 60 |

Four controls, deleting records 1, 9, 18, and 35 separately from `fam_k6.jsonl`, all produced `NG`.

**Certificate replay and numerical checks.** The following are finite computation records, with their ranges stated.

Every frozen family part was replayed, including mex verification, minimality, and comparison with the recorded formulas and counts:

| \(k\) | Parts | Symbolic mex checks | Maximum recorded \(q_{\min}\) |
|---:|---:|---:|---:|
| 2 | 8 | 371 | 1 |
| 4 | 24 | 6,474 | 2 |
| 6 | 50 | 26,884 | 3 |
| 8 | 84 | 82,546 | 9 |

All counts agree with `NOTE2.md:70–73`. The period-type counts also agree exactly.

I compiled `lp.c` from the files reviewed in ANS-439 and ran `famcheck.py k 12` for every \(k\):

| \(k\) | Comparisons | Mismatches | Coverage defects for \(A_0\le a\le12\) |
|---:|---:|---:|---:|
| 2 | 920 | 0 | 0 |
| 4 | 1,520 | 0 | 0 |
| 6 | 2,080 | 0 | 0 |
| 8 | 2,644 | 0 | 0 |

These counts include each part from its own lower bound on \(a\); some comparisons therefore have \(a<A_0\). The same qualification should be added to the wording of `NOTE2.md:75`.

An independent Python implementation generated Grundy values directly from mex and computed primitive word lengths using a prefix-function algorithm. It checked two lattice points per part, each at \(q_{\min}\) and \(Q_0+31\):

| \(k\) | Instances | Largest sampled \(a\) | Largest sampled \(q\) |
|---:|---:|---:|---:|
| 2 | 32 | 62 | 33 |
| 4 | 96 | 63 | 34 |
| 6 | 200 | 64 | 35 |
| 8 | 336 | 65 | 40 |

All **664 instances** matched the predicted words, primitive periods, and preperiods.

The complete mutation controls with seed 1 reproduced the reported results:

| \(k\) | Mutations | Rejected |
|---:|---:|---:|
| 2 | 90 | 86 |
| 4 | 288 | 285 |
| 6 | 600 | 600 |
| 8 | 1,008 | 1,006 |

All nine accepted mutations merely add one block to a constant-period \(V\); they preserve the claimed sequence and primitive period.

For `proof_k8small.jsonl`, the keys are exactly
\[
\{(a,r):6\le a\le9,\ 0\le r<9a\},
\]
with no duplicates: 270 classes. All certificates were replayed, reproducing **289,296 symbolic checks**. The independent implementation checked each class at \(q_1,q_1+7,q_1+19\), giving **810 matches and no failures**. The type counts are \(131\) of \(c+a\), \(79\) of \(c+b\), and \(60\) constant.

Together with the previously accepted Theorem A, this covers all smaller \(a\). I did not rerun the entire Theorem A dataset. The values \(1,2,3,9\) in `NOTE2.md:27` should be identified as maxima for the family certificates; the additional small-\(a\) certificates have maximum recorded \(q_1=12\). These are sufficient thresholds, not claims of least possible thresholds.

**Correction to the \(k=2\) summary.** `NOTE2.md:30` assigns the period according to \(s\) without specifying \(j\). For example,
\[
a=4,\quad k=2,\quad q=1,\quad j=1,\quad s=2,\quad c=18.
\]
The actual sequence is
\[
(000011112222)^\infty,
\qquad \ell=0,\quad p=12,
\]
whereas the unrestricted \(s=a/2\) clause gives \(p=6\).

The frozen table has the correct distinction:

- For \(j=0\): \(p=c+a\) when \(s<a/2\), \(p=3a/2\) when \(s=a/2\), and \(p=3a\) when \(s>a/2\).
- For \(j=1\): \(p=3a\).
- For \(j=2\): \(p=3a\) at \(s=0\), and \(p=c+a\) at \(s>0\).

Its preperiod summary is correct. I did not independently inspect Zhang’s Proposition 3.1, so the bibliographic equivalence claim remains unchecked here.

**External comparison and its limits.** The DOI resolver, Zenodo record/API, and DataCite endpoint for `10.5281/zenodo.24641739` could not be retrieved. No matching local primary document was found.

A web search returned an indexed abstract for *Exact Four-Phase Soliton Dynamics, Cubic Preperiod Explosion, and Shadow-Invariance Laws for Three-Element Subtraction Games*. It displays four-phase formulas for
\[
\{1,2t,m(2t-1)-1\},
\]
including \(q_G=q_P+1\) in Phase I and zero preperiods in Phases II–IV. The full page was also unavailable, so I could not verify its association with the supplied DOI. [Indexed abstract](https://airr.science/papers/ARR-2026-3BW0CKW16W9KNB78/)

I transcribed those indexed formulas and checked the following explicit range using both `lp` and the independent mex implementation:

| \(t\) | \(m\) | Cases | Mismatches |
|---:|---:|---:|---:|
| 3 | 4–39 | 36 | 0 |
| 4 | 5–39 | 35 | 0 |
| 5 | 6–39 | 34 | 0 |

This gives **105 matching cases**; it does not establish that these were exactly the author’s 105 cases.

The conversion in `NOTE2.md:95` needs “in Phase I.” For example, \(\{1,6,19\}\) has a purely periodic Grundy sequence of primitive period \(25\); its outcome sequence is also purely periodic. Both preperiods are zero.

For fixed \(t\), the indexed Phase I expression simplifies to
\[
\ell=(r-1)c+2t(r-2)+2r-2,
\qquad 2\le r\le t.
\]
Thus its slope is at most \(t-1\). The claimed family has \(a=1\) and \(c\equiv-1\pmod{2t-1}\). The cases \(t=3,4\) use ratios \(6,8\) covered by Theorem B; \(t=5\) uses ratio \(10\), outside this theorem.

Literature checking for this report was limited to the stated endpoints and web searches for the DOI and the family/author/phase terms. No novelty or priority claim is made.

**Reproducibility and blocked work.** Scratch programs and logs are under the requested working folder, in `audit/`, including `recheck.py`, `independent.py`, and `external_compare.py`. The frozen bundle needs additional dependencies to run: I used `prover.py`, `certlib.py`, and `lp.c` from the files reviewed in ANS-439, plus `runfam.py` from the surrounding source directory. The replay did not call the inference builder. Those dependencies should accompany a standalone archive.

An optional separate export of replacement final-\(q\) markers stopped when `os.nice(15)` was denied with `Operation not permitted`; that operation was not retried. The completed full `minimality2` replay already establishes existence of those final-\(q\) witnesses. No answer file or source outside the working folder was written.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about a separate note (`NOTE2.md`, not included) with a Theorem B on bases with b/a = 2, 4, 6, 8 that is uniform in a. This theorem and its programs are not part of [AMR-2026-028](../papers/subtraction-games-three-moves/paper.md), which only mentions the report at the end of Section 8, and nothing in the paper depends on it. The results of the note, after the repairs, are part of Theorem 4 of [AMR-2026-035](../papers/subtraction-games-a-ka-c/paper.md). Theorem A of the report is Theorem 3 of the paper. The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `7c311efdfe69a61b6dc5554f5ba3fdd689ad39dd56aa74840e47f0facbdec52e`.
