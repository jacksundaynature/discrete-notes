**REQ-511 — Confirmation referee report**

**Verdict: CORRECT / PROVED.** The consolidated proof correctly establishes Conjecture II for every complete graph \(K_m\), \(m\ge3\), with arbitrary attached leaves. The unified charging definition supports both former Theorems 16.1 and 17.1. The new interval programs repair the earlier certification gap. The consequences, including the bridge extension without the leaf-count restriction, are proved using the cited lemmas.

References below use line numbers in `PROOF.md`, unless another file is named.

| Claim or step | Reference | Verdict |
|---|---|---|
| Order-free criterion and envelope \(B\) | Lines 23–33 | **CORRECT** |
| Unified charges and local estimates | Lines 44–70 | **CORRECT** |
| Former Theorem 16.1 | Proposition 5.1, lines 74–92 | **CORRECT** |
| Former Theorem 17.1 | Lines 96–125 | **CORRECT** |
| K-lemma reductions and analytic cases | Lines 131–224 | **CORRECT** |
| Four-variable certificate and its coverage | Lines 226–247; `cert_boxes.py` | **CORRECT** |
| Outward rounding and logarithmic enclosure | Lines 251–258; `iv.py` | **CORRECT for the operations and domains used** |
| Finite slope certificate | Lines 168–171; `cert_slope.py` | **CORRECT** |
| Constant comparisons | `consts.py` | **CORRECT** |
| Conjecture I, continuous-time tail, and mean bound | Line 17 | **CORRECT / PROVED** |
| Bridge extension without the leaf-count restriction | Line 17, with the cited definition of pieces | **CORRECT / PROVED** |
| Corrections from the three earlier reports | Lines 271–276 | **CORRECTLY APPLIED** |

**1. The unified charging definition**

Lines 48–54 now give a single charging rule. Every core \(i<m\) charges
\[
\left(x-(b_i+n_s)\frac{d_i}{d_s}\right)^+
\]
to each eligible \(s\ne i\). In §6 only, the supplier \(f\) does not issue charges.

For every ordinary charging core \(q\),
\[
a_q-xM+\text{outgoing}_q
\ge \max(1-x,a_q-xM).
\]
Indeed,
\[
a_q-xM
=b_q(1-x)+
\sum_{\substack{s\le e_q\\s\ne q}}
\left((b_q+n_s)\frac{d_q}{d_s}-x\right),
\]
and outgoing charges cancel the negative summands.

The incoming-charge bounds in Lemma 4.1 remain valid with arbitrary leftovers. A positive charge from \(i\) to \(q\) requires \(d_i<d_q\). If \(F\) such claimants satisfy \(i\le e_q\), their contributions imply \(a_q\ge b_q+F\). At most \(b_q-1\) further claimants lie after \(e_q\). Consequently, the count is at most both \(a_q-1\) and \(M-1\).

Thus Lemma 4.3 applies:

- In §5, all earlier cores issue charges, including those with \(n_q=0\).
- In §6, it applies to every nonsupplier core with \(n_q=0\). Removing \(f\) from the possible claimants cannot invalidate an upper bound on incoming charges.

The corrected Q0 conclusion
\[
\mathrm{net}_q\ge xc_q
\]
is essential. For the earlier counterexample
\[
M=2,\quad c=(0,4,3),\quad n=(0,0,3),\quad x=5/9,
\]
core \(1\) has \(a_1=4/3\), vanishing costs and incoming charges, but an outgoing charge \(2/9\). Hence
\[
\mathrm{net}_1=2/9>0=xc_1.
\]
The rewritten inequality handles this correctly.

In §5, the instruction to evaluate intermediate costs with earlier leftovers set to zero permits using the corresponding zero-leftover witnesses and charges. All transfers cancel when the nets are summed. The proof requires lower bounds on Q0 nets, so replacing the old equality by an inequality preserves the argument.

In §6, define \(\widetilde B\) by replacing each intermediate core cost by \(\phi(V_q)\). Since \(V_q\le u_q+X_q\),
\[
\widetilde B\ge B.
\]
Cancellation of the actual transfers gives
\[
\sum_q C_q
=g(y)+(j-y)-\widetilde B
\le g(y)+(j-y)-B.
\]
The direction at line 105 is correct.

The supplier estimate, the degree-ordering identity
\[
u\zeta_l=d_lZ_l+\frac{d_l}{2d_f}
\le d_lZ_l+\frac12,
\]
and the local estimates in Lemma 6.2 also remain correct. The telescope at line 122 explicitly excludes \(f\) from the residual sum, preventing double counting.

**2. Outward rounding in `iv.py`**

The implementation provides valid enclosures throughout the certificate calculations, under the stated IEEE-754 assumptions.

- Addition expands the two endpoint sums outward.
- Negation is exact; subtraction uses negation and enclosed addition.
- Multiplication evaluates all four endpoint products and expands their minimum and maximum outward.
- Division does the same for the four endpoint quotients, with a strictly positive denominator interval.
- `imin` and `imax` use the correct endpoint formulas.

The certificates use finite inputs within these operations’ supported domains. No unsupported division through zero is required.

For logarithms, `iv.py:33` performs exact power-of-two normalization of the floating-point input. The resulting mantissa satisfies the stated coarse rational bounds. Therefore
\[
z=\frac{m-1}{m+1},\qquad |z|<0.172.
\]
Lines 34–36 evaluate the eleven-term polynomial by interval arithmetic. The omitted tail satisfies
\[
\left|
2\sum_{k=11}^{\infty}\frac{z^{2k+1}}{2k+1}
\right|
\le
\frac{2|z|^{23}}{23(1-z^2)}
<10^{-17}.
\]
The symmetric interval added in line 36 covers either sign of the tail. Its floating-point endpoint is also larger than the rational tail bound; my independent audit checked that comparison exactly.

The enclosure of \(\log2\) is valid, including when multiplied by a negative normalization exponent. Monotonicity then justifies endpoint evaluation in `iln`.

Likewise, `taupt` encloses \(s(1-\log s)\) on \(0<s<1\), handles \(s=0\) and \(s\ge1\) explicitly, and `itau` correctly uses monotonicity.

**There is no exponential-function evaluation in these certificates.** The relevant transcendental computations are the enclosed logarithmic series and the rational alternating arctangent sums used to enclose \(\pi\).

In `consts.py`, decimal thresholds are converted from strings to rational quotients and then enclosed. Machin’s formula gives rational lower and upper bounds for \(\pi\); the program checks its final floating-point enclosure against those rational bounds.

Accordingly, accepted certificate values are genuine lower bounds. The earlier global floating-point error estimate is no longer needed. The random tests support implementation checking but are not the justification for outward rounding.

**3. Certificate coverage**

`cert_boxes.py` covers exactly the remaining small-\(M\) analytic range, with harmless enlargements:
\[
M\in\{2,3,4\},\quad
1\le u\le14,\quad
0\le s\le1/M,\quad
us\le1,\quad
s/2\le\zeta\le1,\quad
1\le n\le u.
\]

The reductions for \(n>u\) and \(\zeta>1\) are valid. Allowing real \(n\) strengthens the verification beyond the required integer values.

For a box, the computed \(X\) is an upper bound on every admissible \(x\). Concavity permits checking the endpoints \(0,X\). The logarithmic target is bounded by its tangent at \(X\). The returned maximum combines two separately valid sufficient endpoint tests; it does not mix incompatible tests.

The corner choices in `bound` have the required directions. The initial mesh covers the relaxed domain, subdivision preserves coverage, and the pruning conditions discard only boxes outside that domain. In particular, a rounded product strictly exceeding the exactly representable threshold \(1\) implies that the exact product exceeds \(1\).

Fresh execution reproduced:

| \(M\) | Boxes evaluated | Boxes accepted | Smallest accepted lower bound |
|---:|---:|---:|---:|
| 2 | 47,427 | 32,196 | \(1.27\times10^{-6}\) |
| 3 | 31,378 | 24,229 | \(2.71\times10^{-5}\) |
| 4 | 30,465 | 23,493 | \(1.40\times10^{-5}\) |

All pending boxes were exhausted.

`cert_slope.py` covers every integer \(5\le M\le100\). On each cell \([p_1,p_2]\), it uses \(H(p_2)\) and the logarithm at \(p_1\) in the correct directions. It stops only after an interval upper bound proves that the switching point has been passed.

The fresh run certified all 96 values of \(M\), using 578,321 cells. The smallest reported lower bound for \(\phi-0.11\) was \(0.0112\), at \(M=8\).

The remaining ranges are covered analytically:

- \(u\le1\): line 138;
- \(M\ge5,\ c\le3M/4\): §8;
- \(M\ge5,\ c>3M/4\): §§9.1–9.4;
- \(M>100\) in the slope estimate: line 171;
- \(M=2,3,4,\ u\ge14\): §10.1.

The boundaries are assigned, with overlap at \(u=14\). The 89 comparisons in `consts.py` cover the finite constant checks used by these arguments and §§5–6. All 89 lower endpoints were positive; the smallest was approximately \(2.2222\times10^{-5}\).

**4. Consequences and bridge extension**

For this family, Theorem 1.1 supplies Conjecture II for every admissible order. The cited Lemma 2.2 therefore gives
\[
\sum_{k=1}^{N}\frac1{A_k}\le NH_N
\]
and
\[
\tau(G,v)\le_{\mathrm{st}}\max(E_1,\ldots,E_N),
\qquad E_i\ \text{independent, of mean }N.
\]
Consequently, for \(t\ge0\),
\[
\Pr(\tau(G,v)>t)
\le 1-\bigl(1-e^{-t/N}\bigr)^N
\le \min(1,Ne^{-t/N}),
\]
and
\[
T(G,v)=n\,\mathbb E\tau(G,v)\le nNH_N.
\]
The stochastic assertion concerns continuous time; the stated discrete-time consequence is the expectation bound.

The bridge extension is also proved. Here “piece” must retain its cited meaning: after removing bridges, append a pendant leaf at every bridge attachment. Merely examining the components after deleting bridges would be a different hypothesis.

For the stated class, induction on the vertex count works as follows:

1. If every bridge has a leaf endpoint, Lemma 3.3(a) identifies the graph with one of its pieces. Conjecture II follows from the diameter-two result or Theorem 1.1.
2. Otherwise, cut a bridge with neither endpoint a leaf and form \(G_1^+,G_2^+\). Both have fewer vertices. Their pieces are original pieces or single edges, so both satisfy the same hypothesis.
3. Proposition 3.2 preserves Conjecture II across this bridge decomposition.
4. Lemma 2.2 gives the same sum, stochastic, tail, and mean bounds.

The former leaf-count restriction is unnecessary because Theorem 1.1 now handles every attachment pattern. This establishes the new extension.

**5. Earlier corrections and verification scope**

All requested corrections are present:

| Earlier issue | Location in the rewrite |
|---|---|
| Q0 equality must be a lower bound | Lines 59, 273 |
| Unified charging also requires that lower bound in §5 | Lines 48, 59, 273 |
| Exclude the supplier after telescoping | Line 122 |
| Choose equal-degree ties with \(f\) last in terminal removal | Line 96 |
| Restrict the derivative formula to nonintegers | Line 33 |
| Qualify the old \(0.0041\) margin | Line 274; the new constant output identifies smaller margins |
| Replace the incomplete floating-point error argument | §11 and the interval programs |

I freshly ran all five frozen programs, using unmodified local copies. Every output was byte-identical to its frozen counterpart. This includes the controls. A control returning `NOT CERTIFIED` means failure to certify the modified assertion, not a certified counterexample.

Additional independent exact-rational implementation checks passed:

- 9,000 interval-operation containment checks;
- 134 logarithm enclosures, including extreme finite floating-point inputs;
- 126 \(\tau\)-function enclosures.

The rerun of `final_check.py` found no numerical violations in its 20,000 occupation orders or its 30,000 box comparisons for each \(M=2,3,4\). These sampled checks are **numerical evidence**, separate from the uniform certificates.

I used the previously reviewed small-second-leaf-count result as an input and did not rerun its older certificates. This was a rewrite audit, not a blind review: I read the consolidated justifications before completing the independent reconstruction. No novelty claim or external literature search was made.

Process listing was denied by the sandbox; that diagnostic was stopped without a workaround. The denial did not prevent any certificate run or output comparison.

---

*Editorial note (2026-12-24; added on publication, not part of the report).* The report is about the merged proof in Japanese (`PROOF.md`, not included), from which the text of [AMR-2026-038](../papers/colonization-complete-graphs-leaves/paper.md) was written, with the same section numbers for Sections 2 to 10. The five programs that were run are included in [`programs`](../papers/colonization-complete-graphs-leaves/programs/cert_boxes.py); in `cert_boxes.py`, `cert_slope.py` and `consts.py` the comments were changed afterwards. “The cited lemmas” are those of [AMR-2026-024](../papers/colonization-times/paper.md). The programs written for the review are not included. Names of internal folders and files and links to files on the reviewer's machine were removed or replaced; nothing else was changed. SHA-256 of the original report: `64809bab2e1ce91b2c77d2649d0e37234d3d09c5e05f732c7e62b78bcb69735c`.
