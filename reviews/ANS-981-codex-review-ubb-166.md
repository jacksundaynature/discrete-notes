# Referee report on AMR-2026-166

> *Editorial note (2026-12-26; added on publication, not part of the report).* The report is about a draft of [AMR-2026-166](../papers/biseparable-bases-spans-distinguishable/paper.md); the line numbers refer to it. The changes it asks for were made afterwards and not reviewed again. ANS-932, which it mentions, is the earlier answer of Codex from which the argument started; it is not included. `independent.py` is a program of the reviewer and is not included either. In this copy every `\operatorname` is replaced by `\mathrm`. Apart from a newline added at the end of the file, nothing else was changed. SHA-256 of the original report: `1c7da5639ad7356a868931e7e4b5b7672da70725bcec0da1e870d0d238fc46e7`.

**I withdraw the correction in ANS-932, lines 49–67.** The frozen paper is right. The squared norm of \(e_1\) is \(20\), and the first vector is \(5e_0-e_1\). The proposed replacement \(5e_0-2e_1\) has inner product \(-20\) with \(e_0+e_1\), so it is outside \(S\). I also withdraw the claim that the earlier program outputs conflicted with the displayed product vectors.

**Theorem 1 is CORRECT. Theorem 2 is CORRECT, computer-assisted, for all 27 cases.** I found one ambiguity in the single-flattening control on line 80 and an author-order error on lines 84 and 97. Neither affects the theorems. Neither theorem in full follows immediately from the cited papers. The distinguishability of the two-dimensional complement in Theorem 1 does.

Line numbers below refer to the frozen `paper.md` unless another file is named. I verified the requested `SHA256SUMS` digest prefix `44aa6292` and every entry in the manifest. **PROVED** denotes an argument given below. **COMPUTED** denotes an independent exact calculation.

## 1. Source, quantifiers and transcription — CORRECT

**Source check, lines 9, 13–17, 23–26, 60–66, 96.** The quotation agrees with page 6 of v1 after joining line breaks. The source quantifies over every orthonormal basis and includes the complementary subspaces. It presents an expectation. Theorem 1 of the source concerns the prescribed UBB members, and its Theorem 6 concerns the prescribed qutrit sets. Neither quantifies over replacement bases. The separate-party reading is appropriate in view of the subsequent discussion of stronger properties across cuts. [Bera et al., v1, pp. 3–6 and 11](https://arxiv.org/pdf/2508.17154v1)

**PROVED.** In Eq. (6), \(\omega^-_2=-1/2\). Retaining \(\phi_i^-,\psi_i^-,\eta^-\), multiplying the two \(\psi_i^-\) by 2 and adding the stopper gives exactly line 26. The source's concluding reference on page 3 to \(G^+\) as the UBB is a label slip. Its displayed construction defines \(\mathcal U\), and \(G^+\) itself has only three members.

In Eq. (7), the three rotations of the three \(\phi_i^-\) and two of the \(\psi_i^-\) give 15 vectors. The remaining \(\psi_1^-,\eta_0^-,\eta_2^-\) have rotations \(h,q,m\), respectively. Clearing denominators gives the coefficients \(-2,-3,-3\). The stopper brings the count to 19. The rotation order agrees with the text below Eq. (7), and Eq. (26) confirms the zero triple. The corresponding implementation agrees at `programs/vectors.py:15–39`. [Source, Eqs. (6), (7), (26)](https://arxiv.org/pdf/2508.17154v1)

**COMPUTED.** I checked nonzero mutually orthogonal rows for the six states and for all \(27\) families of 19 states. As an additional check of unextendibility, on each cut the restricted \(2\times2\) minors span all quadratics on \(W\), of dimension 3 for the qubits and 36 for every qutrit case. Thus rank at most one on even one cut forces every coordinate square to vanish.

## 2. Theorem 1 — CORRECT

**PROVED, lines 19 and 23–54.** Orthogonality to the first two pairs in line 26 forces the equal-coordinate triples \(000,001,010\) and \(100,110,111\). The fifth state equates \(011,101\), and the stopper imposes \(3a+2b+3c=0\). This gives exactly the two-dimensional \(W\) of line 32.

The first two local outcomes distinguish four orthogonal branches. Within each branch the last two vectors are orthogonal, including \(\langle u,v\rangle=2-2=0\). The squared norms in outcome order are
\[
(4,20,8,4,4,8,20,4).
\]
The two proposed vectors of \(W\) have \((a,b,c)=(2,0,-2),(1,-3,1)\). The only cross-list inner products with overlapping support reduce to \(5\cdot4-20=0\) and \(8-2\cdot4=0\). The nonzero orthogonal lists therefore have the required memberships and dimensions.

Within \(S\) the outcome supports are \(\{0,1\},\{2,3\},\{4\},\{5\},\{6\},\{7\}\). Within \(W\) they are \(\{0,1\},\{2,3\}\). The promised basis determines the decoding rule. Both announcements go to \(C\), who can identify the state without feedback. The same measurement works for either promise.

**COMPUTED.** The squared norms are \(120,12,4,8,20,4\) for \(S\) and \(24,24\) for \(W\). I independently checked the two spans, orthogonality, supports and the wrong-coefficient control.

## 3. Section 3 lemma — CORRECT, with a wording clarification

**PROVED, lines 68–72.** At line 68, “differences of two fully product vectors that lie in \(W\)” should read “differences \(x-y\in W\) of fully product vectors \(x,y\).” The difference belongs to \(W\). Its two terms can have a common nonzero projection onto \(S\). Requiring both terms individually to belong to \(W\) would invalidate this step.

Group all outcomes by their announced guesses, assigning any unused outcomes to a guess. Positivity of \(E_i\) and \(I-E_i\) gives the asserted action on each \(s_j\) by taking positive square roots. Self-adjointness then kills the off-diagonal blocks. Thus \(F_i=P_WE_iP_W\ge0\) and \(\sum_iF_i=P_W\).

A fully separable positive effect has a finite decomposition into unnormalised product projectors, by local spectral decomposition and finite-dimensional convexity. For a matrix \(X\) of columns \(\pi_k\), \(\mathrm{ran}(XX^*)=\mathrm{ran}X\). Hence every column is in \(\mathbb Cs_i+W\), and applying the same identity to \(P_WX\) proves the range assertion for \(F_i\).

With \(\alpha_k=\langle s_i,\pi_k\rangle\), the coefficients in \(E_is_i\) are \(\overline{\alpha_k}\). For the nonzero coefficients,
\[
\sum_k|\alpha_k|^2=1,\qquad
\sum_k|\alpha_k|^2\frac{w_k}{\alpha_k}=0.
\]
The omitted zero coefficients contribute product vectors in \(W\). Subtracting this weighted mean from \(w'_a\) gives the claimed convex combination of differences of \(\pi_a/\alpha_a\) and \(\pi_b/\alpha_b\). Finally every \(w\in W\) equals \(\sum_i F_iw\). Each generating difference has rank at most two on all three cuts simultaneously.

## 4. Cubic computation and Theorem 2 — CORRECT

**PROVED, lines 72–78.** Each flattening has \(\binom93=84\) maximal minors. If all three ranks are at most two, all 252 cubics vanish. Evaluation at \(w\) is linear on cubics, so \(d^3\in M\) implies \(d(w)^3=0\), hence \(d(w)=0\) over \(\mathbb C\). Rational elimination suffices because extending the coefficient field to \(\mathbb C\) preserves matrix ranks. Five independent linear constraints on the eight-dimensional \(W\) leave dimension three. Containment suffices for the contradiction in line 78.

**COMPUTED, lines 60–66, 74–78 and 92.** I wrote and ran `independent.py` in the assigned working folder. It constructs the states from computational strings, obtains a rational nullspace, clears denominators, expands determinants by signed permutations and reduces sparse coefficient rows using integer cross-multiplication and gcd cancellation. It tests all \(\binom{27}{2}=351\) unordered coordinate pairs. The following results held for **every** triple in \(\{0,1,2\}^3\).

| Quantity | Exact result in each of 27 cases |
|---|---:|
| \(\dim S,\dim W\) | \(19,8\) |
| Cubic monomials in eight variables | 120 |
| Rank of the 252 minors | 115 |
| Pairs giving identically zero differences | 29 |
| Nonzero pair differences whose cubes belong to \(M\), counted by pair | 166 |
| Rank of these linear forms | 5 |
| Common kernel dimension in \(W\) | 3 |

In fact the same five forms suffice throughout. I checked cube membership and independence in every case for
\[
w_{001}-w_j,\qquad j\in\{100,010,210,021,102\}.
\]
Their common kernel gives an explicit containing subspace. The computation establishes the dimension of this kernel. The theorem requires no assertion that every vector in it satisfies the rank conditions.

**GAP in scope, line 80.** “Using only the first flattening finds no such form \(d\)” is **CORRECT** for the recorded control `programs/check_qutrit.py:66–67`, `output/check_qutrit.txt:28`, and **WRONG** as a statement for all 27 cases. For \((0,0,0)\) I obtained rank 79 and zero nonzero hits. For \((0,0,1)\) I obtained rank 80 and 33 hits, including \(d=w_{002}-w_{010}\). Appending its cube leaves the first-cut rank at 80. In total, 11 of the 27 first-cut tests had a nonzero hit. Insert “for \((h,q,m)=(0,0,0)\)” and specify “nonzero coordinate difference.” Theorem 2 uses all three cuts and is unaffected.

## 5. LOCC and limits — CORRECT

**PROVED, lines 76–80.** Each finite LOCC transcript has a product Kraus operator, hence a product positive effect. Grouping transcripts preserves full separability. The trace-one fully separable set is the convex hull of a compact set of pure product projectors in finite dimension, hence compact. Its positive cone is closed by trace normalisation, including the zero limit. Sums, integrals and limits of the grouped effects therefore stay separable. For protocols with arbitrarily small error, group into the 19 guesses first. The tuples of effects lie in a compact set, so a subsequence would converge to a perfect separable POVM if the errors tended to zero. Theorem 2 excludes this as well. [Chitambar et al., Eq. (3)](https://arxiv.org/pdf/1210.4583)

## 6. Attributions and immediate consequences

- **CORRECT, lines 9, 56 and 98.** Walgate et al. cover any two orthogonal pure states shared among any number of parties. This proves distinguishability of every orthonormal basis of the qubit \(W\). [Walgate et al.](https://arxiv.org/pdf/quant-ph/0007098)
- **CORRECT, lines 56 and 99.** Yu, Duan and Ying give an Alice-first distinguishable basis for each \(2\otimes n\) subspace. Applied to \(2\otimes4\), the four-dimensional side may operate jointly. The basis may depend on the cut. The source cites this as [87]. [Yu, Duan and Ying, Theorem 1](https://arxiv.org/pdf/1010.2664)
- **CORRECT in substance, lines 84 and 97. WRONG author order.** Proposition 5 explicitly states the claim about the five-state UBB span. In both places put **Biswas before Bhunia**, as on the v1 title page. The source's proposition concerns a different dimension. I checked the attribution only. [Bera et al., pp. 1, 4–5](https://arxiv.org/pdf/2604.06412)
- **CORRECT as an attribution, lines 85 and 101.** The archived DataCite abstract specifies \(39^3-192=59127\) vectors, excludes perfect separable discrimination of every orthonormal basis on each bipartition, and expressly limits its assertion to its construction. This implies the stated separate-party impossibility there. Direct live retrieval of the DOI and DataCite record was blocked. I checked the saved DataCite record, including its full abstract, and did not independently audit the preprint's proof. [He, DOI record](https://doi.org/10.5281/zenodo.25037346)
- **CORRECT, lines 86 and 100.** Duan, Xin and Ying treat orthogonal three-qubit UPBs. Their Theorem 5 also distinguishes LOCC from separable discrimination in that setting. [Duan, Xin and Ying, Theorem 5](https://arxiv.org/pdf/0708.3559)

**Immediate consequence question, lines 44–56 and 76–86.** Only the complement conclusion of Theorem 1 follows immediately from the two-state result. The separate-party protocol for \(S\) requires additional work. The source's fixed-family results do not settle arbitrary bases of the qutrit spans. He's obstruction uses a protected subspace on a chosen cut. The present argument needs a common spanning condition across three cuts and a computation for the specified complements. Theorem 2 does not follow immediately from those citations. I make no novelty assessment or independent certification of the search history on line 88.

## 7. Lean scope — CORRECT

**Source audit and COMPUTED checks, paper line 92, `lean/QubitSpan.lean:1–97`.** Lines 11–35 define integer lists, dot products, tensor products and the outcome factors. Lines 37–55 encode the three families. Lines 57–71 check outcome structure and the conditional local bases. Lines 75–85 check orthogonality, counts and six explicit linear combinations of the original vectors. Lines 86–90 check outcome disjointness separately and reject the wrong coefficient. Lines 92–97 request the axiom reports.

I independently parsed the integer lists and verified the linear combinations, Gram matrices, expressions in the \(e_i\) and outcome supports. The frozen Lean source is byte-identical to the source accompanying the existing compiler log. That log reports only `propext` for all six theorems. I did not rerun Lean because the required shared lock lies outside the authorised write area.

The file proves finite Boolean and integer identities by `decide`. The interpretation in complex Hilbert space, dimension and basis arguments, measurement probabilities, LOCC implementation, unextendibility, and all of Section 3 remain outside those formal statements. The frozen `run_checks.sh:9–11` invokes Lean directly when available, so it does not itself enforce the project's shared-lock rule.
