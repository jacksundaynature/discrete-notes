# ANS-645 — Confirmation review of AMR-2026-067

**Verdict: Theorem 8.1 and Corollary 6.2 are PROVED. The requested merge checks are CORRECT.** I found no mathematical correction necessary.

Unless otherwise indicated, line references below refer to the frozen `paper.md`.

This was a confirmation review, not a blind review. I read the manuscript’s arguments before completing separate derivations, so the prescribed derive-before-reading order was not fully satisfied. The numerical verifier was independently written from the simultaneous integer update and imports none of the supplied programs.

**1. Theorem 8.1 — PROVED**

The conclusion includes uniqueness of the surviving original run labels, as well as uniqueness of their values.

| Proof step | Verdict | Lines |
|---|---|---|
| Initial admissibility | **CORRECT** | 283 |
| Preservation of admissibility under reduction | **CORRECT** | 285 |
| Termination and strict ordering of terminal sequences | **CORRECT** | 287 |
| Confluence, including cyclic overlaps and \(K=4\) | **CORRECT** | 289–291 |
| Agreement with the actual dynamics, including simultaneous disappearances | **CORRECT** | 293–305 |

Here is a verification of the substantive points.

For initial run lengths \(L_i=\beta_i-\beta_{i-1}\),
\[
x_i-x_{i-1}=L_i+E_i-E_{i-1}.
\]
Consequently,
\[
S=\#\{\text{initial plus signs}\}+J_+-J_-,
\qquad
2S-\ell=\sigma.
\]
Thus the standing assumption \(|\sigma|<\ell\) gives exactly \(0<S<\ell\).

A reduction preserves the alternating sum: replacing
\[
x_i-x_{i+1}+x_{i+2}
\]
by a single entry at the retained label \(i+2\) leaves that sum unchanged. The parity of the retained label agrees with that of \(i\), so the formulas \(S=\ell+a\) or \(S=-a\) in line 285 remain valid. Admissibility is therefore preserved.

Every reduction decreases \(K\) by two. If the cyclic sequence has a nonincreasing edge, it also has a strictly increasing edge, because its total increment over one period is \(\ell>0\). The last nonincreasing edge before an increasing edge supplies a legal reduction. For \(K=2\), admissibility itself gives
\[
x_{-1}<x_0<x_1=x_{-1}+\ell.
\]
Hence every maximal reduction sequence terminates in a strictly increasing sequence.

For confluence, two different legal reductions cannot start at adjacent labels. At \(K=4\), two possible starts would therefore be opposite. Their two nonincreasing-edge increments would have sum at most zero, whereas that sum equals \(S\) or \(\ell-S\), both positive. Thus there is at most one legal first reduction at \(K=4\).

For \(K\ge6\), disjoint triples commute, including when one triple crosses the chosen period boundary. The only remaining overlap, up to exchanging the reductions, is at starts \(i\) and \(i+2\). Write
\[
(a,b,c,d,e)=(x_i,x_{i+1},x_{i+2},x_{i+3},x_{i+4}),
\]
where
\[
a\ge b<c,\qquad c\ge d<e.
\]

Reducing first at \(i\) leaves \(a-b+c\ge c\ge d<e\), so the other reduction remains possible. Reducing first at \(i+2\) leaves
\[
c-d+e>c>b,
\]
so the reduction at \(i\) remains possible. Both orders retain the same label \(i+4\), with value
\[
a-b+c-d+e,
\]
and leave all other surviving labels and values identical. This is the required local diamond. Induction on \(K\) proves uniqueness of the terminal labelled sequence.

Finally, the reduction agrees with actual run disappearance. Retain the old run labels temporarily through one update, before merging. If run \(j+1\) vanishes, then
\[
\beta_j=\beta_{j+1},\qquad E_{j+1}=0.
\]
Neighboring runs cannot both vanish, so
\[
x_j\ge x_{j+1}<x_{j+2}.
\]
Thus each disappearance supplies the guarded inequality required by the reduction.

Several simultaneous disappearances split into maximal chains
\[
i+1,i+3,\ldots,i+2m-1.
\]
A chain cannot occupy an entire parity class, because both signs remain present. Its surviving constituent runs merge into the run retaining label \(i+2m\), whose invariant is
\[
x_{i+2m}
+\sum_{s=0}^{m-1}(x_{i+2s}-x_{i+2s+1}).
\]
This is exactly the result of successive legal reductions at
\[
i,i+2,\ldots,i+2m-2.
\]
Each preceding reduction only increases the next retained value, so subsequent reductions remain legal. Different maximal chains use disjoint sets of labels.

Updates without a disappearance preserve the invariants. Once all excess is exhausted, the remaining invariants are the strictly ordered final token boundaries. Therefore the actual final word realizes a terminal reduction sequence. Confluence proves that every permitted elimination order gives those same boundaries and surviving labels.

The strict guard \(x_{i+1}<x_{i+2}\) is essential. The unguarded counterexample discussed in line 307 is consistent with the theorem and does not contradict it.

**2. Corollary 6.2 — PROVED**

The statement and proof at lines 143–145 are correct.

Let the initial word have \(A\) plus signs and \(r\) runs of each sign. Since run counts cannot increase,
\[
r\ge\rho,\qquad A\ge r,\qquad \ell-A\ge r.
\]
This proves the lower bounds on the initial numbers of signs.

If \(A=\rho\), then \(r=\rho\). Initial and final run counts coincide, so no run vanishes. Conservation of the sum gives
\[
2P-\ell
=2\rho-\ell+2(J_+-J_-),
\]
hence
\[
J_+-J_-=P-\rho.
\]
Conversely, among the words counted by Theorem 6.1, that excess difference forces \(A=\rho\).

Put
\[
D(t)=\frac1{(1-t)^{\ell-2\rho}(1-t^\rho)}.
\]
Theorem 6.1 gives
\[
F(p,q)=(1+p)^{P-\rho}(1+q)^{M-\rho}D(pq).
\]
A numerator monomial \(p^a q^b\) has
\[
a-b\le P-\rho,
\]
with equality only when \(a=P-\rho\) and \(b=0\). The denominator contributes equal powers of \(p\) and \(q\). Therefore
\[
[p^{j+P-\rho}q^j]F(p,q)
=[t^j]D(t),
\]
which proves the claimed formula. This also covers \(\ell=2\rho\), when it reduces to \(1/(1-t^\rho)\).

**3. Merge checks — CORRECT**

The requested spot-check found no substantive drift in the statements or proofs of Sections 3–7.

| Merged result | Frozen source | Assessment |
|---|---|---|
| Theorem 3.1, lines 53–61 | NOTE36, Theorem 2, lines 38–46 | Same bound, sharpness statement, and construction |
| Propositions 4.1–4.2, lines 65–95 | NOTE36, Propositions 3–4, lines 50–69 | Same formulas and hypotheses; the expanded encoding and gap argument preserve the proof |
| Theorem 5.1, lines 99–111 | NOTE36, Theorem 5, lines 73–80 | Same invariant and no-disappearance criterion; \(K\) clarifies the initial run count |
| Theorem 6.1, lines 115–141 | NOTE36, Theorem 6, lines 84–96 | Same generating function and trace calculation; finite-module wording is more explicit |
| Corollary 6.2, lines 143–145 | NOTE36, Corollary 7, lines 98–100 | Same mathematical content, verified above |
| Theorem 7.1 and Lemma 7.2, lines 149–187 | NOTE37, Theorem 1 and Lemma 2, lines 26–53 | Same characterization, uniqueness, reconstruction, and length formulas |
| Theorem 7.3, lines 189–249 | NOTE37, Theorem 3, lines 57–85 | Same operators, coefficient extraction, denominator, and positivity statement |
| Corollaries 7.4–7.5, lines 251–269 | NOTE37, Corollaries 4–5, lines 87–97 | Same formulas, length threshold, and diagonal specialization |

Both suggestions from ANS-644 were incorporated:

- **Admissibility in the converse reconstruction:** line 187 explicitly states that the reconstructed word has the sum of \(w\), hence \(|\sigma|<\ell\). This supplies the previously implicit justification.
- **Separate counts of applicable final words:** line 316 distinguishes the 494 general final words, the 168 with \(\rho=1\), and the 226 satisfying \(\ell\le2\rho+3\), matching ANS-644.

The withdrawn multiple-loss remark is not used in the merged proofs. Section 8 supplies the guarded reduction argument that was previously absent.

The Section 11 claim that the conversion-family checks were added is also supported by inspection: `check_basic.py`, lines 16–34 and 59–62, now constructs and checks those families, rather than merely retaining an unused conversion log.

**4. Independent numerical verification**

These are **numerical checks**, separate from the proofs above.

The independently written `verify_independent.py` completed with exit code zero. It enumerated every labelled initial word satisfying \(|\sigma|<\ell\) and the following bounds on each of \(J_+,J_-\):

| Length \(\ell\) | Bound | Initial words | Maximum pairs lost |
|---:|---:|---:|---:|
| 2 | 6 | 14 | 0 |
| 3 | 6 | 294 | 0 |
| 4 | 5 | 2,274 | 1 |
| 5 | 4 | 8,750 | 1 |
| 6 | 3 | 17,008 | 2 |
| 7 | 2 | 15,666 | 2 |
| 8 | 2 | 48,222 | 3 |
| **Total** | | **92,228** | **3** |

For every enumerated word, the verifier:

- Recursively explored every legal reduction choice and obtained exactly one terminal sequence, retaining original labels and integer lifts.
- Checked preservation of \(S\) at every explored reduction and strict cyclic ordering at termination.
- Compared the decoded terminal word with direct simulation of the simultaneous integer update.
- Checked the sign-count conclusions of Corollary 6.2.

There were **54,404** initial words losing at least one pair and **3,655** having exactly \(\rho\) initial plus signs. All **906** coefficient comparisons for Corollary 6.2 within the fully enumerated excess ranges agreed.

The output is recorded in `independent.log` in the working folder. I did not rerun the entire supplied merged suite or independently repeat the literature searches. No novelty claim is made.

**Required mathematical corrections: none.**

---

*Editorial note (2026-12-25; added on publication, not part of the report).* The report is about a form of [AMR-2026-067](../papers/signed-cyclic-words/paper.md) before the publication of version 1. Between it and version 1 only the status, the remarks on the number of all start words in the abstract and in Section 1, the section on provenance (Section 11 in version 1) and the README were changed, and the line numbers of the paper in the report are the same in version 1. Version 2 added Sections 9 and 10 and a Lean proof of Theorem 3.1, which this report does not cover; the statements and proofs of Sections 2 to 8 are the same. NOTE36 and NOTE37 are the notes of [ANS-643](ANS-643-codex-signed-words.md) and [ANS-644](ANS-644-codex-signed-words-2.md), the first one after its correction; they are not included. The program and the log of the review are not included. In the title the request number was replaced by the number of the report; nothing else was changed. SHA-256 of the original report: `b042bf81f58afaeed9e376f754e2f45aea28ce73c1b2baea62808f0e7c594653`.
