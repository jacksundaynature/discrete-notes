**Confirmation review of AMR-2026-045**

**Verdict: the requested corrections are CORRECT.** The new upper bounds were reproduced, and the lower-bound search for \(n=18\) completed successfully. Thus \(u(18)=54\) was freshly reproduced. For \(u(20)=64\), I verified the upper bound; the lower bound retains the disclosed dependence on the submitted C++ implementation and its recorded run.

All line references below refer to the submitted `paper.md`, unless another file is named. All 15 entries in `SHA256SUMS` matched.

| Item | Verdict | Evidence type |
|---|---|---|
| Containment definition and Lemma 1 repair | **CORRECT** | Proved |
| Corollary 5 numerical certification | **CORRECT** | Certified numerical evaluation |
| C1 attribution | **CORRECT** | Source checked |
| GL title | **CORRECT** | Source checked |
| Replacement of “not a coincidence” wording | **CORRECT** | Accurately describes the proved result |
| Completeness of the finite search | **CORRECT** | Proved enumeration argument; source inspected |
| Corollary 6 proof | **CORRECT** | Proved |
| Theorem 7: \(u(18)=54\) | **CORRECT** | Upper and lower computations rerun |
| Theorem 7: \(u(20)=64\) | **CORRECT as a recorded computer-assisted result** | Upper computation rerun; lower computation not rerun |
| Review-status and implementation disclosures | **CORRECT** | Consistent with ANS-542 |

**Containment and Lemma 1 — CORRECT, lines 35–45.**

The definition in line 37 requires injectivity, strict descent along target edges, and separate host-child branches for two target children. These conditions preserve last common ancestors and give the required rooted subdivision embedding. The target root may map below the host root, as required by the induced-subtree convention.

Line 43 now explicitly suppresses every unary vertex, including a unary root. Internal vertices of a full binary target map to branching vertices and survive suppression. Target leaf images can first be extended to host leaves; their incomparability prevents collisions and preserves their pairwise last common ancestors. This also handles a singleton target.

The subsequent resolution of higher-degree vertices is valid. Each target branching vertex uses two attachment branches and can be mapped to their last common ancestor in the resolving caterpillar. The internal vertices of different replacement gadgets are distinct, so the resulting map remains injective. Both transformations preserve the number of leaves. The repair therefore proves \(b(n)=u(n)\).

**Corollary 5 — CORRECT, lines 119–137 and `programs/constant.py`, lines 3–25.**

The integral tail bounds in lines 125–129 have the correct directions. With \(N=10000\), my independent directed interval calculation certified
\[
\zeta(1.7286472)>2.0000000100463666>2,
\]
and
\[
\zeta(1.7286473)<1.9999999499547271<2.
\]
Since \(\zeta\) is strictly decreasing on \((1,\infty)\),
\[
\boxed{1.7286472<\rho<1.7286473}.
\]

The defect table was reproduced. Its subtraction uses only exact values of \(u(j)\) for \(j\le12\), because \(k\le25\). Thus it does not subtract uncertain lower bounds.

Writing
\[
C=1+\sum_{k\le25}d_k\bigl(k^{-\rho}-(k+1)^{-\rho}\bigr),
\]
the independent interval program gives the outward-rounded enclosure
\[
\boxed{
1.0179383737721396<C<1.0179384793798792
}.
\]
Consequently, the paper’s assertion
\[
1.017938<C<1.017939
\]
is correct.

The submitted `constant.py` also ran successfully and reproduced `data/constant.txt` exactly. Its \(10^{-30}\) safety allowance is ample: at 50-digit precision, the logarithms, products and exponentials involved have bounded magnitudes, and even a conservative accumulation estimate over the 10,000 summands is below \(10^{-38}\). Python documents the correctly rounded `ln` and `exp` operations used here. [Python Decimal documentation](https://docs.python.org/3/library/decimal.html)

The final sentence of line 137 correctly limits the upper endpoint to this finite coefficient; it does not assert an upper bound on \(u(n)/F(n)\).

**Attribution and wording — CORRECT.**

Lines 9 and 23 now credit C1 for the comparison with A173382 and the coincidence remark. C1’s introduction and Table 1 contain that comparison, including \(u(12)\le28\). [C1, introduction and Table 1](https://arxiv.org/pdf/2308.06580v1)

The GL reference in line 183 now has the correct title beginning “Better Labeling Schemes…”. Its Section 4.1, Lemma 4, contains the attributed inequality. [GL, title page and Lemma 4](https://arxiv.org/pdf/1707.06011)

Line 31’s replacement wording accurately separates the recurrence explanation from the finite equality classification. It avoids claiming that the lower-bound recurrence alone explains every equality.

**Completeness of the finite search — CORRECT, lines 65 and 75.**

The additional explanation supplies the essential bounds:
\[
\sum_{h\ge1}(N_h(T)-\ell_h)=\sigma,\qquad
N_h(T)-\ell_h\ge0,
\]
and, for the candidate’s height \(H\),
\[
n-1\le H\le n-1+\sigma.
\]
The lower height bound follows from containing the \(n\)-leaf caterpillar. Each height from \(n\) through \(H\) contributes at least one unit of excess, proving the upper bound.

Given \(T_{h+1}\) with \(k\) leaves, every possible extension adds one mandatory child below each leaf, an optional second child there, and an optional missing child at each existing unary vertex. Choosing \(e\) optional positions gives exactly \(N_h=k+e\). This is the construction implemented in `exact_univ.cpp`, lines 40–56 and 87–90.

Pruning by failure with all remaining positions enabled is safe by monotonicity of containment. Every genuine universal tree passes every required truncated-target test; Lemma 3 makes the final full-target test sufficient. Requiring only a sample of valid targets remains sufficient for an exclusion result.

The literature-search statement in line 176 separately acknowledges that those searches were not exhaustive. I did not reproduce every historical literature query and make no novelty determination.

**Corollary 6 — CORRECT, lines 139–141.**

Set \(\gamma=\max(\beta,0)<\rho\). Then \(1+\delta(k)=O(k^\gamma)\), so Proposition 4 gives
\[
u(n)\le Cn^\gamma\sum_{m\le n}H(m)m^{-\gamma}.
\]
Partial summation yields
\[
\sum_{m\le n}H(m)m^{-\gamma}
=F(n)n^{-\gamma}
+\gamma\int_1^n F(t)t^{-\gamma-1}\,dt
=O(n^{\rho-\gamma}).
\]
For \(\gamma=0\), the integral term vanishes. Hence \(u(n)=O(n^\rho)\), as claimed.

**Theorem 7 — computational verification.**

I ran the submitted `check_trees.py` without modification. It exited successfully with `ALL OK`.

| \(n\) | Witness leaves | All \(n\)-leaf target shapes | Missing |
|---|---:|---:|---:|
| 18 | 54 | 56,011 | 0 |
| 20 | 64 | 293,547 | 0 |

The checker enumerates unordered full binary shapes by their root split and evaluates containment using the correct alternatives: containment entirely below either child, or containment across both children in either orientation.

I also reconstructed both path constructions from the sequences in lines 96–97 and the witnesses in `minimal_trees.txt`. They matched the supplied trees exactly, including their leaf totals.

The negative-control run produced precisely the intended failures:

| \(n\) | Leaves after deletion | Missing targets |
|---|---:|---:|
| 12 | 27 | 28 |
| 18 | 53 | 558 |
| 20 | 63 | 1,298 |

Its exit code was 1, as expected.

For the lower bound at \(n=18\), I rebuilt `exact_univ.cpp` and ran
```sh
MAXSLACK=1 ./exact_univ 18 2.0 1 2 3 5 6 9 10 14 16
```
The complete output was
```text
n 18 lower bound 52, required trees 56011 (all)
leaves 52: 0 trees (tested 3293)
leaves 53: 0 trees (tested 92906308)
```
This matches `data/exact.txt`. Together with the theoretical lower bound \(52\), the exclusions prove \(u(18)\ge54\); the checked witness proves the reverse inequality.

I did not rerun the lower-bound search for \(n=20\). Its recorded exclusions at 61, 62 and 63 leaves use sampled targets, which is logically sufficient for lower bounds under the audited exhaustive candidate search. That part remains evidence from the submitted implementation and recorded computation.

**Status wording — CORRECT, lines 5, 90, 156 and 162–169; README lines 17–22.**

The submitted text correctly says that Theorem 7 was absent from ANS-542 and had not been reviewed. It also correctly discloses that its lower bounds rest on the C++ implementation alone. This review adds a rerun for \(n=18\), not an independent lower-bound implementation. For subsequent wording, distinguish the freshly checked upper bounds and repeated \(n=18\) search from the unrepeated \(n=20\) lower-bound run.

**Execution record.** Computations ran sequentially and single-threaded. The upper checker took approximately 1.15 seconds with peak RSS 57,475,072 bytes. The \(n=18\) search took approximately 98.98 seconds with peak RSS 441,040,896 bytes. All completed runs stayed below 3 GB. Scratch logs and the independent interval program remain in the assigned working folder.

The environment refused the requested priority adjustment; no escalation was attempted. Darwin also rejected the requested address/data limit values, so RSS monitoring supplied a 2.5 GB stopping threshold. No computation reached that threshold.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the text of [AMR-2026-045](../papers/universal-binary-trees/paper.md) before its last changes; its line numbers refer to that version. In the published `paper.md` the lines up to line 95 have the same numbers, the later ones do not. **After the report these parts were added, and they have not been reviewed:** the value u(19) = 57 in Theorem 7, Proposition 9, the paragraph on the form of the smallest trees in Section 5, the programs `exact_univ2.cpp`, `recursion.py` and `shapes.py` with their outputs, and the tree with 57 leaves in `data/trees_18_20.txt`, which had only the trees for n = 18 and n = 20. The two sequences for paths in lines 96 and 97 of the submitted text are no longer in the paper; Proposition 9 gives a general construction instead, and the two trees are unchanged. In `check_trees.py` the control now includes n = 19; the check itself was not changed. The statements about the reviews were changed too. The programs and logs of the review are not included. The request number was removed, and the name of an internal folder and the word “frozen” were replaced; nothing else was changed. SHA-256 of the original report: `197e281e5a55799f3809e54c43891c79eaac0b12ae3b012c7220d6c9459dfc34`.
